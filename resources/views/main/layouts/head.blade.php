<!DOCTYPE html>
<html lang="id">

<head>

    @php
        $seoName = trim(data_get($company ?? null, 'name') ?: config('app.name', 'Planet Padel'));
        $seoTagline = trim(data_get($company ?? null, 'tagline') ?: 'Booking lapangan padel');
        $seoCity = trim(data_get($company ?? null, 'city') ?: '');
        $seoAddress = trim(data_get($company ?? null, 'address') ?: '');
        $seoPhone = trim(data_get($company ?? null, 'phone') ?: '');
        $seoEmail = trim(data_get($company ?? null, 'email') ?: '');
        $seoTitle = $seoName . ' | Booking Lapangan Padel';
        $seoDescription = \Illuminate\Support\Str::limit($seoName . ' menyediakan booking lapangan padel dan fasilitas olahraga dengan mudah, cepat, dan nyaman.' . ($seoCity ? ' Lokasi: ' . $seoCity . '.' : ''), 155, '');
        $seoCanonical = url()->current();
        $seoLogo = data_get($company ?? null, 'logo_url') ? URL::to('/storage') . '/' . data_get($company, 'logo_url') : URL::to('/assets/img/banner-img.png');
        $seoIcon = data_get($company ?? null, 'icon_url') ? URL::to('/storage') . '/' . data_get($company, 'icon_url') : $seoLogo;
        $seoKeywords = implode(', ', array_filter([
            $seoName,
            'Planet Padel',
            'booking lapangan padel',
            'lapangan padel',
            'sewa lapangan padel',
            $seoCity ? 'lapangan padel ' . $seoCity : null,
        ]));
        $seoSchema = array_filter([
            '@context' => 'https://schema.org',
            '@type' => 'SportsActivityLocation',
            'name' => $seoName,
            'url' => URL::to('/'),
            'logo' => $seoLogo,
            'image' => $seoLogo,
            'description' => $seoDescription,
            'telephone' => $seoPhone ?: null,
            'email' => $seoEmail ?: null,
            'address' => ($seoAddress || $seoCity) ? array_filter([
                '@type' => 'PostalAddress',
                'streetAddress' => $seoAddress ?: null,
                'addressLocality' => $seoCity ?: null,
                'addressCountry' => 'ID',
            ]) : null,
            'sameAs' => array_values(array_filter([
                data_get($company ?? null, 'instagram'),
                data_get($company ?? null, 'facebook'),
                data_get($company ?? null, 'youtube'),
            ])),
        ]);
    @endphp

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=0">
    <meta name="description" content="{{ $seoDescription }}">
    <meta name="keywords" content="{{ $seoKeywords }}">
    <meta name="author" content="{{ $seoName }}">
    <meta name="robots" content="index, follow">
    <meta name="theme-color" content="#a92578">
    <link rel="canonical" href="{{ $seoCanonical }}">
    <meta property="og:type" content="website">
    <meta property="og:site_name" content="{{ $seoName }}">
    <meta property="og:title" content="{{ $seoTitle }}">
    <meta property="og:description" content="{{ $seoDescription }}">
    <meta property="og:url" content="{{ $seoCanonical }}">
    <meta property="og:image" content="{{ $seoLogo }}">
    <meta property="og:locale" content="id_ID">
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="{{ $seoTitle }}">
    <meta name="twitter:description" content="{{ $seoDescription }}">
    <meta name="twitter:image" content="{{ $seoLogo }}">
    {{-- particulary for ngrok thing --}}
    <meta http-equiv="Content-Security-Policy" content="upgrade-insecure-requests">   
    <meta name="csrf-token" content="{{ csrf_token() }}">     
    {{-- --------------------- --}}
	  <title>{{ $seoTitle }}</title>

    <!-- Favicon -->
    <link rel="shortcut icon" href="{{ $seoIcon }}" type="image/x-icon">
    <script type="application/ld+json">
        @json($seoSchema, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE)
    </script>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/bootstrap.min.css">

    <!-- Fontawesome CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/plugins/fontawesome/css/fontawesome.min.css">
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/plugins/fontawesome/css/all.min.css">

    <!-- Feathericon CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/feather.css">

    <!-- Owl Carousel CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/owl.carousel.min.css">

    <!-- Animation CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/aos.css">

    <!-- Fancybox CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/plugins/fancybox/jquery.fancybox.min.css">

    <!-- Datetimepicker CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/bootstrap-datetimepicker.min.css">
    
    <!-- Select2 CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/plugins/select2/css/select2.min.css">
    {{-- <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" /> --}}

    <!-- Fancybox CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/plugins/fancybox/jquery.fancybox.min.css">    

    <!-- Main CSS -->
    <link rel="stylesheet" href="{{ URL::to('/')}}/assets/css/custom.css">
    <link rel="stylesheet" href="{{ URL::to('/')}}/css/planet-padel-theme.css?v={{ filemtime(public_path('css/planet-padel-theme.css')) }}">
  <script src="{{ URL::to('/')}}/assets/js/sweetalert2.all.min.js"></script>

</head>

<body>

    <!-- Main Wrapper -->
    <div class="main-wrapper">
