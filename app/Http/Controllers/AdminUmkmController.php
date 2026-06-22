<?php

namespace App\Http\Controllers;

use App\Models\Umkm;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use Cviebrock\EloquentSluggable\Services\SlugService;

class AdminUmkmController extends Controller
{
    
    public function index()
    {
        return view('admin.umkm.index', [
            'umkms' => Umkm::orderBy('id', 'DESC')->get()
        ]);
    }

    
    public function create()
    {
        return view('admin.umkm.create');
    }

    
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'foto'      => 'required|mimes:jpeg,jpg,png|max:2048',
            'produk'    => 'required|string|max:255',
            'slug'      => 'required|unique:umkms,slug',
            'harga'     => 'required|numeric',
            'no_hp'     => 'required|numeric',
            'deskripsi' => 'required|string'
        ], [
            'foto.required'         => 'Wajib menambahkan foto!',
            'foto.mimes'            => 'Format foto hanya boleh jpeg, jpg, atau png.',
            'produk.required'       => 'Wajib menambahkan nama produk!',
            'slug.required'         => 'Slug tidak boleh kosong!',
            'slug.unique'           => 'Slug sudah digunakan!',
            'harga.required'        => 'Wajib menambahkan harga!',
            'harga.numeric'         => 'Harga harus berupa angka!',
            'no_hp.required'        => 'Wajib menambahkan nomor HP!',
            'no_hp.numeric'         => 'Nomor HP harus berupa angka!',
            'deskripsi.required'    => 'Wajib menambahkan deskripsi produk!'
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        
        $path = $request->file('foto')->store('img-produk', 'public');

        Umkm::create([
            'foto'      => $path,
            'produk'    => $request->produk,
            'slug'      => $request->slug,
            'harga'     => $request->harga,
            'no_hp'     => $request->no_hp,
            'deskripsi' => $request->deskripsi,
            'user_id'   => auth()->id(),
        ]);

        return redirect('/admin/umkm')->with('success', 'Berhasil menambahkan produk UMKM.');
    }

    
    public function edit($id)
    {
        $umkm = Umkm::findOrFail($id);

        return view('admin.umkm.edit', compact('umkm'));
    }

    
    public function update(Request $request, $id)
    {
        $umkm = Umkm::findOrFail($id);

        $rules = [
            'produk'    => 'required|string|max:255',
            'harga'     => 'required|numeric',
            'no_hp'     => 'required|numeric',
            'deskripsi' => 'required|string',
        ];

        
        if ($request->slug != $umkm->slug) {
            $rules['slug'] = 'required|unique:umkms,slug';
        } else {
            $rules['slug'] = 'required';
        }

        
        if ($request->hasFile('foto')) {
            $rules['foto'] = 'mimes:jpeg,jpg,png|max:2048';
        }

        $validator = Validator::make($request->all(), $rules);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        
        if ($request->hasFile('foto')) {
            if ($umkm->foto && Storage::disk('public')->exists($umkm->foto)) {
                Storage::disk('public')->delete($umkm->foto);
            }
            $path = $request->file('foto')->store('img-produk', 'public');
        } else {
            $path = $umkm->foto;
        }

        $umkm->update([
            'foto'      => $path,
            'produk'    => $request->produk,
            'slug'      => $request->slug,
            'harga'     => $request->harga,
            'no_hp'     => $request->no_hp,
            'deskripsi' => $request->deskripsi,
            'user_id'   => auth()->id(),
        ]);

        return redirect('/admin/umkm')->with('success', 'Produk UMKM berhasil diperbarui.');
    }

    
    public function destroy($id)
    {
        $umkm = Umkm::findOrFail($id);

        if ($umkm->foto && Storage::disk('public')->exists($umkm->foto)) {
            Storage::disk('public')->delete($umkm->foto);
        }

        $umkm->delete();

        return redirect('/admin/umkm')->with('success', 'Produk UMKM berhasil dihapus.');
    }

    
    public function slug(Request $request)
    {
        $slug = SlugService::createSlug(Umkm::class, 'slug', $request->produk);
        return response()->json(['slug' => $slug]);
    }
}
