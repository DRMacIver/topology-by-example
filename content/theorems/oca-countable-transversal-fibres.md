---
name: 'Under $\mathsf{OCA}$, countable sets meeting fibre subcontinua give local path connectedness'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.Crossing.locallyPathConnectedSpace_of_countable_transversals
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, metrizable, locally-path-connected]
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md). Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space
and $p:X\to Y$ continuous with $Y$ [metrizable](../properties/metrizable.md). Suppose in every fibre
there is a countable subset meeting all its nondegenerate subcontinua,
that is, compact connected subsets of the fibre containing two
distinct points. Then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

In each fibre the members of a disjoint family of nondegenerate
subcontinua can be assigned distinct points of the indicated countable
set. Moreover [such a fibre has a countable base](compact-transversal-countable-base.md),
since it is closed. Its subcontinua inherit this property.
Apply the [Suslinian fibre criterion](oca-suslinian-subcontinua.md). $\blacksquare$
