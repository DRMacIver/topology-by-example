---
name: Discrete covers of countable cofinite layer extensions
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [~result.sigma-discrete, arg1.sigma-discrete]
  - [~arg1.sigma-discrete, result.sigma-discrete]
  - [~result.sigma-closed-discrete, arg1.sigma-closed-discrete]
  - [~arg1.sigma-closed-discrete, result.sigma-closed-discrete]
  - [~result.weakly-sigma-discrete, arg1.weakly-sigma-discrete]
  - [~arg1.weakly-sigma-discrete, result.weakly-sigma-discrete]
status: lean
lean: TopologyByExample.CofiniteLayer.weaklySigmaDiscrete_iff
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.sigmaDiscrete_iff.mp,
   TopologyByExample.CofiniteLayer.sigmaDiscrete_iff.mpr,
   TopologyByExample.CofiniteLayer.sigmaClosedDiscrete_iff.mp,
   TopologyByExample.CofiniteLayer.sigmaClosedDiscrete_iff.mpr,
   TopologyByExample.CofiniteLayer.weaklySigmaDiscrete_iff.mp,
   TopologyByExample.CofiniteLayer.weaklySigmaDiscrete_iff.mpr⟩
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md) of $X$
has each of the following properties if and only if $X$ has it.

- [σ-discreteness](../properties/sigma-discrete.md)
- [σ-closed-discreteness](../properties/sigma-closed-discrete.md)
- [Weak σ-discreteness](../properties/weakly-sigma-discrete.md)

## Proof

The original copy and the singletons of the added layer form a countable
closed cover. Each singleton has all three properties, and each
property passes to countable closed unions by the union theorems for
[σ-discreteness](sigma-discrete-unions.md),
[σ-closed-discreteness](sigma-closed-discrete-closed-unions.md) and
[weak σ-discreteness](weakly-sigma-discrete-closed-unions.md).

Conversely, intersect the layers of any of the three covers with
$X$. Discreteness is preserved and every layer or finite initial
union that was closed remains relatively closed. $\blacksquare$
