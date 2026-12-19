---
name: Local relative compactness in strongly Choquet Menger collectionwise Hausdorff D-spaces with open orbits
kind: implication
hypotheses: [strongly-choquet, collectionwise-hausdorff, open-orbits, van-douwen-d-space, menger]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.local_of_choquet_cwh
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
[Menger](../properties/menger.md) [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space](../properties/van-douwen-d-space.md)
with [open orbits](../properties/open-orbits.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x\in X$. By the [selection theorem](choquet-open-selection-region.md)
the orbit of $x$ contains a nonempty open set $W$ such that each open
cover of $X$ admits a finite subfamily whose union has closure containing
$\overline W$. Thus $\overline W$ is [compact](collectionwise-d-compact-finite-closures.md).

Choose $y\in W$ and a homeomorphism carrying $y$ to $x$.
The image of $W$ is an open neighbourhood of $x$ with compact closure,
since its closure is the image of $\overline W$. $\blacksquare$
