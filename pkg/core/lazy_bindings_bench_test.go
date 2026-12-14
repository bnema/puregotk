package core_test

import (
	"testing"

	"bnema.dev/puregotk/pkg/core"
)

// BenchmarkLazyResolverRegisterResolved measures the per-call cost generated
// bindings pay once their symbol is resolved. Every generated function calls
// Register before each native call, so this is a hot path.
func BenchmarkLazyResolverRegisterResolved(b *testing.B) {
	resolver := core.NewLazyResolver(
		func(string) ([]string, error) { return []string{"libdemo.so"}, nil },
		func(string) (uintptr, error) { return 1, nil },
		func(target any, _ []uintptr, _ string) error {
			*(target.(*func())) = func() {}
			return nil
		},
	)
	var target func()
	if err := resolver.Register(&target, "DEMO", "demo_symbol"); err != nil {
		b.Fatal(err)
	}
	b.ReportAllocs()
	b.ResetTimer()
	for b.Loop() {
		if err := resolver.Register(&target, "DEMO", "demo_symbol"); err != nil {
			b.Fatal(err)
		}
	}
}
