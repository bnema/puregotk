// Command blank measures pre-main initialization for the v4 import set.
package main

import (
	_ "bnema.dev/puregotk/v4/adw"
	_ "bnema.dev/puregotk/v4/gdk"
	_ "bnema.dev/puregotk/v4/gio"
	_ "bnema.dev/puregotk/v4/glib"
	_ "bnema.dev/puregotk/v4/gtk"
)

func main() {}
