---
name: Projective covering properties pass from countable powers to factors
kind: transfer
operator: countable-power
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~result.projectively-gamma, arg1.projectively-gamma]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Projectively.of_power h,
  fun h ↦ TopologyByExample.Projectively.of_power h,
  fun h ↦ TopologyByExample.Projectively.of_power h,
  fun h ↦ TopologyByExample.Projectively.of_power h,
  fun h ↦ TopologyByExample.Projectively.of_power h⟩
status: lean
lean: TopologyByExample.Projectively.of_power
---
## Statement

Each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from the [countable power](../operators/countable-power.md)
$X^{\mathbb N}$ to $X$.

## Proof

Project onto the first coordinate. This continuous map is onto because
constant sequences realize all values. Each property passes to
continuous images. $\blacksquare$
