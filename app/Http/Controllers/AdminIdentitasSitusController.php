<?php

namespace App\Http\Controllers;

use App\Models\Situs;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;

class AdminIdentitasSitusController extends Controller
{
    public function index()
    {
        return view('admin.identitas-situs.index', [
            'situs' => Situs::first()
        ]);
    }

    public function update(Request $request, $id)
    {
        $situs = Situs::findOrFail($id);

        
        $validator = Validator::make($request->all(), [
            'nm_desa'   => 'required',
            'kecamatan' => 'required',
            'kabupaten' => 'required',
            'provinsi'  => 'required',
            'kode_pos'  => 'required',
            'logo'      => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ], [
            'nm_desa.required'   => 'Wajib menambahkan nama desa!',
            'kecamatan.required' => 'Wajib menambahkan kecamatan!',
            'kabupaten.required' => 'Wajib menambahkan kabupaten!',
            'provinsi.required'  => 'Wajib menambahkan provinsi!',
            'kode_pos.required'  => 'Wajib menambahkan kode pos!',
            'logo.image'         => 'File logo harus berupa gambar!',
            'logo.mimes'         => 'Logo harus berformat jpg, jpeg, atau png!',
            'logo.max'           => 'Ukuran logo maksimal 2MB!',
        ]);

        if ($validator->fails()) {
            return back()->withErrors($validator)->withInput();
        }

        
        if ($request->hasFile('logo')) {
            
            if ($situs->logo) {
                Storage::disk('public')->delete($situs->logo);
            }

            $path = 'img-logo/';
            $file = $request->file('logo');
            $fileName = uniqid() . '.' . $file->getClientOriginalExtension();
            $logo = $file->storeAs($path, $fileName, 'public');
        } else {
            $logo = $situs->logo;
        }

        $situs->update([
            'logo'      => $logo,
            'nm_desa'   => $request->nm_desa,
            'kecamatan' => $request->kecamatan,
            'kabupaten' => $request->kabupaten,
            'provinsi'  => $request->provinsi,
            'kode_pos'  => $request->kode_pos,
        ]);

        return redirect('/admin/identitas-situs')->with('success', 'Berhasil memperbarui identitas situs');
    }
}
