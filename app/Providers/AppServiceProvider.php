<?php

namespace App\Providers;

use App\Models\Blog;
use App\Models\Company;
use App\Models\BlogCategory;
use App\Models\Type;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        Schema::defaultStringLength(191);

        view()->share('company', Schema::hasTable('companies') ? Company::first() : null);
        view()->share('lastestBlogs', Schema::hasTable('blogs') ? Blog::where("is_published", "1")->limit(5)->orderBy('created_at', 'DESC')->get() : collect());
        view()->share('blogCategories', Schema::hasTable('blog_categories') ? BlogCategory::withCount('blogs')->get() : collect());
        view()->share('types', Schema::hasTable('types') ? Type::orderBy('index', 'ASC')->get() : collect());
    }
}
