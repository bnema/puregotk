module bnema.dev/puregotk/examples/myapp-gnome-gomod

go 1.25.0

tool github.com/dennwc/flatpak-go-mod

require (
	bnema.dev/puregotk v0.0.0-00010101000000-000000000000
	bnema.dev/puregotk/examples/mylib-gtk-meson-go v0.0.0-00010101000000-000000000000
)

require (
	bnema.dev/purego v0.13.0-bnema.4 // indirect
	github.com/dennwc/flatpak-go-mod v0.1.1-0.20251220152743-1642390bc050 // indirect
	github.com/goccy/go-yaml v1.18.0 // indirect
	golang.org/x/mod v0.31.0 // indirect
)

replace (
	bnema.dev/puregotk v0.0.0-00010101000000-000000000000 => ../..
	bnema.dev/puregotk/examples/mylib-gtk-meson-go v0.0.0-00010101000000-000000000000 => ../mylib-gtk-meson-go
)
