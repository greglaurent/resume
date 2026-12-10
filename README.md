# resume

Personal resume, composed with Press and the live Cascade library, following the
document layout used in `~/Documents/scribble`.

Build with `just build`. Home Manager provides `@local/press:0.1.0` and
`@local/cascade:0.0.0`, and the font packages in
`~/.config/nixos/modules/home/fonts.nix` provide Font Awesome 7.

```text
main.typ          configures Cascade and composes the sections
formatter.typ     Press/Cascade formatter
masthead.typ      renderers: arrangement and spacing, typography through l
summary.typ
experience.typ
education.typ
clearance.typ
content/          the text each renderer imports
```
