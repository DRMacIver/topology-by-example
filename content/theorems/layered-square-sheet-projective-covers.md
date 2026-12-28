---
name: Projective covering properties of layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~arg1.projectively-menger, result.projectively-menger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~arg1.projectively-hurewicz, result.projectively-hurewicz]
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~arg1.projectively-sigma-compact, result.projectively-sigma-compact]
status: lean
lean: TopologyByExample.Sheet.projectivelyMenger_iff
lean_proof: >-
  let m := TopologyByExample.Sheet.projectivelyMenger_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  let h := TopologyByExample.Sheet.projectivelyHurewicz_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  let s := TopologyByExample.Sheet.projectivelySigmaCompact_iff
  (X := X) (P := unitInterval × unitInterval) (b := true);
  ⟨m.1, m.2, h.1, h.2, s.1, s.2⟩
---
## Statement

The [layered square sheet](../operators/layered-square-sheet.md) over
$X$ is [projectively Menger](../properties/projectively-menger.md),
[projectively Hurewicz](../properties/projectively-hurewicz.md) or
[projectively σ-compact](../properties/projectively-sigma-compact.md)
exactly when $X$ has the respective property.

## Proof

Every separable metrizable image of $X$ is an image of the sheet
by composition with the first projection. Conversely, a continuous
map from the sheet into a separable metrizable space is continuous
also on the ordinary product, since its target is regular. The three
properties pass from $X$ to the ordinary product by the
[σ-compact factor theorem](product-sigma-compact-projective-selection.md),
as the square is compact. $\blacksquare$
