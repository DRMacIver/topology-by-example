---
name: Monotone normality from collectionwise Hausdorffness and dense isolated points
kind: implication
hypotheses: [collectionwise-hausdorff, t1, submaximal, dense-isolated-points]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.SubmaximalSpace.monotone_normal
---
## Statement

Every $T_1$ [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submaximal](../properties/submaximal.md) space with
[dense isolated points](../properties/dense-isolated-points.md) is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

The non-isolated points form a closed discrete set since the
complement of any subset of them is dense and hence open.
By collectionwise Hausdorffness choose pairwise disjoint open
neighbourhoods $V_x$ of the non-isolated points $x$.
Given $x\in U$ with $U$ open, put $H(x,U)=V_x\cap U$ for
non-isolated $x$ and $H(x,U)=\{x\}$ otherwise. If $x\ne y$
and $H(x,U)$ meets $H(y,W)$, at least one of $x,y$ is isolated.
This point must belong to the other neighbourhood, giving the
required cross-membership property. $\blacksquare$
