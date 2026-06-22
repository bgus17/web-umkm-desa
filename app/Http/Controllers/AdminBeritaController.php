<?php

namespace App\Http\Controllers;

use App\Models\Berita;
use App\Models\Kategori;
use App\Models\PostStatus;
use Illuminate\Support\Str;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Cviebrock\EloquentSluggable\Services\SlugService;

class AdminBeritaController extends Controller
{
    /**
     * Tampilkan daftar berita dan draft.
     */
    public function index()
    {
        return view('admin.berita.index', [
            'beritas' => Berita::where('status_id', 2)
                ->with(['user', 'status'])
                ->orderBy('id', 'DESC')
                ->get(),
            'beritaDraft' => Berita::where('status_id', 1)
                ->with(['user', 'status'])
                ->orderBy('id', 'DESC')
                ->get(),
        ]);
    }

    /**
     * Form tambah berita baru.
     */
    public function create()
    {
        return view('admin.berita.create', [
            'postStatus' => PostStatus::all(),
            'kategories' => Kategori::all(),
        ]);
    }

    /**
     * Simpan berita baru.
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'gambar'      => 'required|mimes:jpeg,jpg,png|max:2048',
            'judul'       => 'required|max:255',
            'slug'        => 'required|unique:beritas,slug',
            'body'        => 'required',
            'kategori_id' => 'required',
            'status_id'   => 'required',
        ], [
            'gambar.required'      => 'Wajib menambahkan gambar!',
            'gambar.mimes'         => 'Format gambar hanya jpeg, jpg, atau png.',
            'judul.required'       => 'Judul wajib diisi!',
            'slug.required'        => 'Slug wajib diisi!',
            'slug.unique'          => 'Slug sudah digunakan!',
            'body.required'        => 'Isi berita wajib diisi!',
            'kategori_id.required' => 'Kategori wajib dipilih!',
            'status_id.required'   => 'Status wajib dipilih!',
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Simpan gambar ke storage
        $path = $request->file('gambar')->store('img-berita', 'public');

        Berita::create([
            'judul'       => $request->judul,
            'slug'        => $request->slug,
            'body'        => $request->body,
            'gambar'      => $path,
            'excerpt'     => Str::limit(strip_tags($request->body), 100),
            'user_id'     => auth()->id(),
            'status_id'   => $request->status_id,
            'kategori_id' => $request->kategori_id,
        ]);

        return redirect('/admin/berita')->with('success', 'Berhasil menambahkan berita baru.');
    }

    /**
     * Form edit berita.
     */
    public function edit($id)
    {
        $berita = Berita::findOrFail($id);

        return view('admin.berita.edit', [
            'berita'     => $berita,
            'kategories' => Kategori::all(),
            'postStatus' => PostStatus::all(),
        ]);
    }

    /**
     * Update berita.
     */
    public function update(Request $request, $id)
    {
        $berita = Berita::findOrFail($id);

        $rules = [
            'judul'       => 'required|max:255',
            'body'        => 'required',
            'kategori_id' => 'required',
            'status_id'   => 'required',
        ];

        // Validasi slug jika berubah
        if ($request->slug != $berita->slug) {
            $rules['slug'] = 'required|unique:beritas,slug';
        } else {
            $rules['slug'] = 'required';
        }

        // Tambah validasi gambar jika ada upload baru
        if ($request->hasFile('gambar')) {
            $rules['gambar'] = 'mimes:jpeg,jpg,png|max:2048';
        }

        $validator = Validator::make($request->all(), $rules);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // Hapus gambar lama jika ada yang baru
        if ($request->hasFile('gambar')) {
            if ($berita->gambar && Storage::disk('public')->exists($berita->gambar)) {
                Storage::disk('public')->delete($berita->gambar);
            }

            $path = $request->file('gambar')->store('img-berita', 'public');
        } else {
            $path = $berita->gambar;
        }

        $berita->update([
            'judul'       => $request->judul,
            'slug'        => $request->slug,
            'body'        => $request->body,
            'gambar'      => $path,
            'excerpt'     => Str::limit(strip_tags($request->body), 100),
            'user_id'     => auth()->id(),
            'status_id'   => $request->status_id,
            'kategori_id' => $request->kategori_id,
        ]);

        return redirect('/admin/berita')->with('success', 'Berita berhasil diperbarui.');
    }

    /**
     * Hapus berita.
     */
    public function destroy($id)
    {
        $berita = Berita::findOrFail($id);

        
        if ($berita->gambar && Storage::disk('public')->exists($berita->gambar)) {
            Storage::disk('public')->delete($berita->gambar);
        }

        $berita->delete();

        return redirect('/admin/berita')->with('success', 'Berita berhasil dihapus.');
    }

    
    public function slug(Request $request)
    {
        $slug = SlugService::createSlug(Berita::class, 'slug', $request->judul);
        return response()->json(['slug' => $slug]);
    }
}
