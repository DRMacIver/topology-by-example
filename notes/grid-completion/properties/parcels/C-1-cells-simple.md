# Parcel C-1: direct facts on the small and π-Base-mapped spaces

Brief for one agent. Size: **medium** (many easy facts, two medium). Depends on: F0; uses statements
owned by T-C and T-D (cite them as hypotheses if those parcels have not landed; do not reprove them).

Read: research note §5.2 (the grid) and §5.3 (the direct proofs); `content/spaces/<id>/index.md` and
the space's Lean file `lean/TopologyByExample/Spaces/<Name>.lean` for each space below.

## Lean file

`lean/TopologyByExample/Wip/GridCellsSimple.lean`, one section per space in that space's namespace; the
integration parcel moves each section into the space's file.

## The facts (value; the argument is in research §5.3)

| space (Lean file) | facts to prove |
|---|---|
| Arens–Fort space (`ArensFort.lean`) | not extremally disconnected; scattered |
| cofinite ℕ (`CofiniteNat.lean`) | hyperconnected (Mathlib `IrreducibleSpace (CofiniteTopology ℕ)`); countable; no isolated point |
| cofinite ℝ (`CofiniteReal.lean`) | hyperconnected (same instance); second category (nowhere dense sets are finite) |
| double arrow (`DoubleArrow.lean`) | not countable (may exist already: grep) |
| empty space | not second category (`IsMeagre.empty`); the type is in the generated check, no file of its own: put it in the Wip file |
| one-point space | second category |
| left ray on ω₁ (`LeftRay.lean`) | hyperconnected; ultraconnected; scattered |
| lexicographic square (`LexicographicSquare.lean`) | not totally path disconnected (a vertical segment is a path) |
| ω₁ (`OmegaOne.lean`) | scattered; not ccc |
| ℚ (`Rationals.lean`) | no isolated point |
| Sierpiński space (`Sierpinski.lean`) | hyperconnected |
| βℕ (`StoneCechNaturals.lean`) | extremally disconnected (Mathlib: `CompactT2.Projective.extremallyDisconnected StoneCech.projective`); not scattered (ℕ* has no isolated point: **medium**) |

Before proving a fact, check with `uv run python -m topology_by_example.content space <id>` and research
§5.2 that it is one the theory does not derive; assert only those listed. Everything else on these
spaces is derived.

## Done when

The Wip file builds with no warnings, linter clean, no `sorry`, standard axioms. Hand back: space,
property, value, declaration, one-line proof summary (for the value files).
