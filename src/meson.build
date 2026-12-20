plug_files = files(
    'IOHelper.vala',
    'PantheonAccountsServicePlugin.vala',
    'Plug.vala',
    'ThumbnailGenerator.vala',
    'WallpaperOperation.vala',
    'Views/Appearance.vala',
    'Views/Dock.vala',
    'Views/Multitasking.vala',
    'Views/Text.vala',
    'Views/Wallpaper.vala',
    'Widgets/SolidColorContainer.vala',
    'Widgets/WallpaperContainer.vala',
)

switchboard_dep = dependency('switchboard-3')
switchboard_plugsdir = switchboard_dep.get_pkgconfig_variable('plugsdir', define_variable: ['libdir', libdir])

configuration = configuration_data()
configuration.set('LOCALEDIR', join_paths(get_option('prefix'), get_option('localedir')))
configuration.set('GETTEXT_PACKAGE', gettext_name)

config_file = configure_file(
    input: 'Config.vala.in',
    output: '@BASENAME@',
    configuration: configuration
)

plug_deps = [
    glib_dep,
    gio_dep,
    gobject_dep,
    granite_dep,
    gtk_dep,
    hdy_dep,
    dependency('gexiv2'),
    posix_dep,
    switchboard_dep
]

plug_vala_args = []

poisk_core_dep = dependency('poisk-core', required: get_option('poisk'))
if poisk_core_dep.found()
    plug_files += files('Views/Poisk.vala')
    plug_deps += [
        poisk_core_dep,
        dependency('gee-0.8'),
        dependency('libadwaita-1'),
    ]
    plug_vala_args += ['-D', 'HAVE_POISK']
endif

shared_module(
    meson.project_name(),
    plug_files,
    config_file,
    plug_resources,
    vala_args: plug_vala_args,
    dependencies: plug_deps,
    install: true,
    install_dir : join_paths(switchboard_plugsdir, 'personal')
)
