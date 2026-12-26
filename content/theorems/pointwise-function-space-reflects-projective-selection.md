---
name: Projective covering properties of the target of a function space
kind: transfer
operator: pointwise-function-space
clauses:
  - [~result.projectively-sigma-compact, arg2.projectively-sigma-compact]
  - [~result.projectively-menger, arg2.projectively-menger]
  - [~result.projectively-rothberger, arg2.projectively-rothberger]
  - [~result.projectively-hurewicz, arg2.projectively-hurewicz]
  - [~result.projectively-gamma, arg2.projectively-gamma]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.Projectively.target h,
  fun h ↦ TopologyByExample.Projectively.target h,
  fun h ↦ TopologyByExample.Projectively.target h,
  fun h ↦ TopologyByExample.Projectively.target h,
  fun h ↦ TopologyByExample.Projectively.target h⟩
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Projectively.target
---
## Statement

Let $X$ be nonempty. Each of the
[five projective covering properties](projective-selection-continuous-images.md)
passes from the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ to $Y$.

## Proof

Evaluate at one point of $X$. Evaluation is continuous for the pointwise
topology, and constant functions make it onto. Each property passes to
continuous images. $\blacksquare$
