---
name: Small Q-sets give a cardinal bound for normal spaces
kind: general
concerns:
  properties: [countably-compact, normal]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ExtremalTree.power_le_of_small_qSubsets
---
## Statement

Suppose $\aleph_0\le\kappa\le\mathfrak c$ and every subset of
[Cantor space](../spaces/cantor-set/index.md) of cardinality less
than $\kappa$ is a [$Q$-set](../axioms/uncountable-q-set.md).

Let $X$ be [countably compact](../properties/countably-compact.md)
and [normal](../properties/normal.md). If $X$ has a sequence whose
sets of terms on disjoint sets of indices have disjoint closures, then
$|X|\ge 2^\kappa$.

## Proof

Index $\kappa$ distinct points of Cantor space by the ordinals
$i<\kappa$. Each initial segment through $i$ has cardinality less
than $\kappa$, so is a $Q$-set. Apply the
[branch counting theorem](q-set-initial-segments-and-normal-spaces.md).
$\blacksquare$
