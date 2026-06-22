<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class Kebudayaan extends Model
{
    use HasFactory;

    protected $fillable = [
        'nama_kebudayaan',
        'slug',
        'deskripsi',
        'foto',
    ];

    public static function boot()
    {
        parent::boot();

        static::creating(function ($model) {
            $model->slug = Str::slug($model->nama_kebudayaan);
        });
    }
}
