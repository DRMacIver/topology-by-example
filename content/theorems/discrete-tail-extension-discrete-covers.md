---
name: Discrete covers of discrete tail extensions
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.sigma-discrete, arg1.sigma-discrete]
  - [~arg1.sigma-discrete, result.sigma-discrete]
  - [~result.sigma-closed-discrete, arg1.sigma-closed-discrete]
  - [~arg1.sigma-closed-discrete, result.sigma-closed-discrete]
  - [~result.weakly-sigma-discrete, arg1.weakly-sigma-discrete]
  - [~arg1.weakly-sigma-discrete, result.weakly-sigma-discrete]
status: lean
lean: TopologyByExample.DiscreteTailExtension.weaklySigmaDiscrete_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.sigmaDiscrete_iff.mp,
   TopologyByExample.DiscreteTailExtension.sigmaDiscrete_iff.mpr,
   TopologyByExample.DiscreteTailExtension.sigmaClosedDiscrete_iff.mp,
   TopologyByExample.DiscreteTailExtension.sigmaClosedDiscrete_iff.mpr,
   TopologyByExample.DiscreteTailExtension.weaklySigmaDiscrete_iff.mp,
   TopologyByExample.DiscreteTailExtension.weaklySigmaDiscrete_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md) of $X$
has each of the following properties if and only if $X$ has it.

- [σ-discreteness](../properties/sigma-discrete.md)
- [σ-closed-discreteness](../properties/sigma-closed-discrete.md)
- [Weak σ-discreteness](../properties/weakly-sigma-discrete.md)

## Proof

The roots form a closed copy of $X$ and each row of leaves is closed
and discrete. These countably many closed subspaces cover the extension.
Apply the union theorems for [σ-discreteness](sigma-discrete-unions.md),
[σ-closed-discreteness](sigma-closed-discrete-closed-unions.md) and
[weak σ-discreteness](weakly-sigma-discrete-closed-unions.md).

Conversely, intersect each discrete layer with the roots. Every layer
or finite initial union that was closed remains relatively closed.
$\blacksquare$
