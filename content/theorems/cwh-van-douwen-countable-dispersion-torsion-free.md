---
name: Torsion-free fundamental groups for collectionwise Hausdorff D-spaces with a countable dispersion set
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseDispersion.torsionFree_dSpace
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Fix $x$ and put $F=\overline{\{x\}}$. Assign the whole space to
each point of $F$ and the complement of $F$ to every other point.
To cover $x$, a closed discrete kernel must meet $F$. Every point of
that kernel is closed in $X$, so $x$ has a closed specialisation.
Apply the [compact support criterion for torsion in fundamental groups](compact-curves-torsion-free.md). $\blacksquare$
