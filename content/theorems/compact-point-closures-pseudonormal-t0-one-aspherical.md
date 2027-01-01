---
name: 'Asphericity for pseudonormal T₀ spaces with compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.SmallClassRetraction.aspherical
lean_proof: >-
  TopologyByExample.SmallClassRetraction.aspherical h1 TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

The [closed points](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$ homotopy equivalent to $X$, since every
indistinguishability class is a singleton. As a retract $Y$ has
[dimension at most one](retract-covering-dimension.md).
Thus the [higher homotopy groups of $Y$](weak-hausdorff-dimension-one-aspherical.md)
vanish. Homotopy equivalence gives the same conclusion for $X$. $\blacksquare$
