---
name: Collectionwise Hausdorff submaximal T₁ spaces with dense isolated points are monotonically normal
kind: implication
hypotheses: [t1, collectionwise-hausdorff, submaximal, dense-isolated-points]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.SubmaximalSpace.monotone_normal
---
## Statement

Every [$T_1$](../properties/t1.md) [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submaximal](../properties/submaximal.md) space with
[dense isolated points](../properties/dense-isolated-points.md) is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

The non-isolated points form a closed discrete set, since the
complement of any set of them contains the dense set of isolated points
and is therefore open.
By collectionwise Hausdorffness choose pairwise disjoint open
neighbourhoods $V_x$ of the non-isolated points $x$.
Given $x\in U$ with $U$ open, put $H(x,U)=V_x\cap U$ for
non-isolated $x$ and $H(x,U)=\{x\}$ otherwise. If $x\ne y$
and $H(x,U)$ meets $H(y,W)$, at least one of $x,y$ is isolated.
This point must belong to the other neighbourhood, giving the
required cross-membership property. $\blacksquare$
