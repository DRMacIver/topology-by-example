---
name: Collectionwise Hausdorff submaximal spaces with dense isolated points are hereditarily paracompact
kind: implication
hypotheses: [collectionwise-hausdorff, submaximal, dense-isolated-points]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.SubmaximalSpace.hereditary_of_collectionwise
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submaximal](../properties/submaximal.md) space with
[dense isolated points](../properties/dense-isolated-points.md) is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Let $D$ be the dense set of isolated points. For every subset $E$
of its complement, $X\setminus E$ is dense and therefore open.
Thus the non-isolated points form a closed discrete set. Collectionwise
Hausdorffness provides pairwise disjoint open neighbourhoods for
them. Hence [all subspaces are ultraparacompact](separated-derivative-ultraparacompact-subspaces.md).
Disjoint open covers are locally finite. $\blacksquare$
