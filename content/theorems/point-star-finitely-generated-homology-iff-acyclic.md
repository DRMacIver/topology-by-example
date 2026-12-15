---
name: Finite generation on a star characterises acyclicity of a path connected branch
kind: transfer
operator: point-star
clauses:
  - [~arg1.path-connected, ~result.finitely-generated-homology, arg1.acyclic]
  - [~arg1.path-connected, ~arg1.acyclic, result.finitely-generated-homology]
conditions: [arg1.nonempty]
lean_proof: "⟨fun hp ↦ by let := hp; exact TopologyByExample.PointStar.fg_iff.mp, fun hp ↦ by let := hp; exact TopologyByExample.PointStar.fg_iff.mpr⟩"
status: lean
lean: TopologyByExample.PointStar.fg_iff
---
## Statement

For a nonempty [path connected](../properties/path-connected.md) space
$X$, the [star of pointed copies](../operators/point-star.md) has
[finitely generated total homology](../properties/finitely-generated-homology.md)
if and only if $X$ is [acyclic](../properties/acyclic.md).

## Proof

Finite generation of homology of the star in every positive degree
[forces vanishing in those degrees](point-star-finite-generation.md)
on $X$. Conversely, acyclicity [passes to the star](point-star-acyclic.md),
leaving only a single copy of the integers in degree zero. $\blacksquare$
