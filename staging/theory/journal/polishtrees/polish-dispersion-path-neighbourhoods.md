---
name: Small closed path connected neighbourhoods at a dense set of points
kind: general
concerns: {properties: [completely-metrizable, separable, contractible, has-countable-dispersion-set, baire, path-connected]}
status: lean
lean: TopologyByExample.DendriteTheory.exists_dense_isGδ_path_nhds
---
## Statement

Let $X$ be a [contractible](../properties/contractible.md)
[Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
There is a dense $G_\delta$ subset $G$ of $X$ such that every $x\in G$
has a neighbourhood base in $X$ consisting of closed path connected sets.

## Proof

A Polish space is second countable, regular and Hausdorff, and by
complete metrizability it is a Baire space. Apply the
[inverse image theorem](dispersion-baire-path-preimages.md) to the
identity map of $X$. $\blacksquare$
