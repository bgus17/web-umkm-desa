<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class KebudayaanController extends Controller
{
    public function index()
    {
        return view('kebudayaan.index');
    }
}
