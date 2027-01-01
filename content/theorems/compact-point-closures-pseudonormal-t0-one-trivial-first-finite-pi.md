---
name: 'Finite fundamental groups from trivial first homology in pseudonormal T₀ spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.SmallClassRetraction.finite_of_trivial
lean_proof: >-
  TopologyByExample.SmallClassRetraction.finite_of_trivial h1 TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If the [first integral homology vanishes](../properties/trivial-first-homology.md),
then $X$ has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The [closed points](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$ homotopy equivalent to $X$, since every
indistinguishability class is a singleton. As a retract $Y$ has
[dimension at most one](retract-covering-dimension.md).
The first homology of $Y$ also vanishes, so its
[fundamental groups are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The retraction induces isomorphisms on fundamental groups. $\blacksquare$
