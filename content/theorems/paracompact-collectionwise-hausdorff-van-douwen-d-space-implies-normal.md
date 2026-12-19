---
name: Paracompact collectionwise Hausdorff D-spaces are normal
kind: implication
hypotheses: [paracompact, collectionwise-hausdorff, van-douwen-d-space]
conclusion: normal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.normal_of_dSpace
---
## Statement

Every [paracompact](../properties/paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [normal](../properties/normal.md).

## Proof

Each point $x$ specialises to a closed point. Put $C=\overline{\{x\}}$
and assign $X$ to points of $C$ and $X\setminus C$ elsewhere. A closed
discrete set whose assigned neighbourhoods cover $X$ meets $C$, and
each of its points is closed in $X$.

The [proof for $T_0$ spaces](paracompact-collectionwise-hausdorff-t0-implies-normal.md)
uses $T_0$ only to obtain these closed specialisations. Separating them
and applying the locally finite refinement argument twice again gives
normality. $\blacksquare$
