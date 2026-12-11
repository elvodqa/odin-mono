# odin-mono

Odin bindings for the Mono embedding API.

For macos, pass an extra linker flag:
`odin run examples/embed_hello -extra-linker-flags:"-Wl,-rpath,$PWD/lib/macos/aarch64"`

Embedders must call `mono_config_parse(nil)` after `mono_set_dirs`. This loads
`$MONO_PREFIX/etc/mono/config`, which contains the dllmap for `System.Native`
to `libmono-native.dylib`. Without it, anything that touches `System.Console`
will fail with `DllNotFoundException: System.Native`.

## License

Mono is Copyright (C) Novell, Inc, Xamarin Inc and Contributors, licensed under
the MIT license and LGPL-2.1 — see <https://www.mono-project.com/docs/faq/licensing/>.
