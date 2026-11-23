module bnema.dev/puregotk/examples/mylib-gtk-meson-go

go 1.25.0

replace bnema.dev/puregotk v0.0.0-00010101000000-000000000000 => ../..

require (
	bnema.dev/purego v0.13.0-bnema.4
	bnema.dev/puregotk v0.0.0-00010101000000-000000000000
)

require (
	github.com/google/go-cmp v0.7.0 // indirect
	golang.org/x/tools v0.38.0 // indirect
	mvdan.cc/gofumpt v0.9.2 // indirect
)
