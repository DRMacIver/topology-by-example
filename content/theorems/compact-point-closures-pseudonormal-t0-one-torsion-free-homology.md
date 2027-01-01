---
name: 'Torsion-free homology for pseudonormal T₀ spaces with compact point closures in dimension at most one'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.SmallClassRetraction.torsionFreeHomology
lean_proof: >-
  TopologyByExample.SmallClassRetraction.torsionFreeHomology h1 TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The [closed points](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$ homotopy equivalent to $X$, since every
indistinguishability class is a singleton. As a retract $Y$ has
[dimension at most one](retract-covering-dimension.md).
Now [integral homology of $Y$](weak-hausdorff-dimension-one-torsion-free-homology.md)
is torsion-free. Homotopy equivalence gives an isomorphism on integral
homology in each degree. $\blacksquare$
