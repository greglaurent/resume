# resume

Personal resume, composed with Press and the live Cascade library.

Build with `just build`. Home Manager provides `@local/press:0.1.0` and
`@local/cascade:0.0.0`. The font packages in
`~/.config/nixos/modules/home/fonts.nix` provide Quattrocento Sans, Quattrocento,
and Font Awesome 7. Run `nix-rbs` after changing that module to activate the fonts.

`formats/us/apply.typ` selects fonts by family name through Cascade's `fonts` config,
the same way as the other documents in `~/Documents/scribble`. It also controls
composition, size, and page geometry. `formats/us/formatter.typ` extends the
Press/Cascade formatter with resume-specific components and spacing.
