---
name: 'Torsion-free fundamental groups for pseudonormal T₀ spaces with compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.SmallClassRetraction.torsionFreeFundamentalGroup
lean_proof: >-
  TopologyByExample.SmallClassRetraction.torsionFreeFundamentalGroup h1 TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [closed points](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$ homotopy equivalent to $X$, since every
indistinguishability class is a singleton. As a retract $Y$ has
[dimension at most one](retract-covering-dimension.md).
The [fundamental groups of $Y$](weak-hausdorff-dimension-one-torsion-free.md)
are torsion-free. The retraction induces an isomorphism on fundamental
groups at every basepoint, giving the assertion. $\blacksquare$
