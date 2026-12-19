---
name: Splicing injective paths in countable-dimensional collectionwise Hausdorff spaces
kind: implication
hypotheses: [t0, countably-metacompact, countable-dimensional, connected, locally-injectively-path-connected, collectionwise-hausdorff]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.DimensionPathSplicing.collectionwise
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[countably metacompact](../properties/countably-metacompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space
of [countable dimension](../properties/countable-dimensional.md).
If $X$ is [locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Suppose $\overline{\{x\}}$ and $\overline{\{y\}}$ are disjoint.
Choose a [closed point in each closure](t0-countably-metacompact-countable-dimensional-closed-point.md).
The two closed points form a closed discrete set, so by collectionwise
Hausdorffness they have disjoint open neighbourhoods. These also contain
$x$ and $y$ respectively. Their product misses the diagonal of $X\times X$.

Thus every pair in the closure of the diagonal has a common
specialisation. The [splicing argument for the closure of the diagonal](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
then makes equality or joinability by an injective path transitive.
The resulting equivalence classes are open by local injective path
connectedness, so connectedness gives the conclusion. $\blacksquare$
