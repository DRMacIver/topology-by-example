---
name: Torsion-free homology for collectionwise Hausdorff D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseOne.homology_dSpace
---
## Statement

Let $X$ be a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Fix $x$ and put $F=\overline{\{x\}}$. Assign the whole space to
each point of $F$ and the complement of $F$ to every other point.
To cover $x$, a closed discrete kernel must meet $F$. Every point of
that kernel is closed in $X$, so $x$ has a closed specialisation.
Apply the [compact support criterion for torsion in homology](compact-curves-torsion-free-homology.md). $\blacksquare$
