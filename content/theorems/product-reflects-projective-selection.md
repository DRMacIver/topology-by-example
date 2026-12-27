---
name: Projective covering properties of product factors
kind: transfer
operator: product
clauses:
  - [~result.projectively-sigma-compact, arg1.projectively-sigma-compact]
  - [~result.projectively-menger, arg1.projectively-menger]
  - [~result.projectively-rothberger, arg1.projectively-rothberger]
  - [~result.projectively-hurewicz, arg1.projectively-hurewicz]
  - [~result.projectively-gamma, arg1.projectively-gamma]
exchange: true
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Projectively.factor h,
  fun h ↦ TopologyByExample.Projectively.factor h,
  fun h ↦ TopologyByExample.Projectively.factor h,
  fun h ↦ TopologyByExample.Projectively.factor h,
  fun h ↦ TopologyByExample.Projectively.factor h⟩
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.Projectively.factor
---
## Statement

Let $Y$ be nonempty. Each of the
[five projective covering properties](projective-selection-continuous-images.md)
passes from $X\times Y$ to $X$. The same holds with the factors exchanged.

## Proof

Projection onto $X$ is continuous and is onto since $Y$ is nonempty.
Each property passes to continuous images. $\blacksquare$
