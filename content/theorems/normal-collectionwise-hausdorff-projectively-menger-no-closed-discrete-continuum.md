---
name: Closed discrete sets in normal collectionwise Hausdorff projectively Menger spaces
kind: implication
hypotheses: [normal, collectionwise-hausdorff, projectively-menger]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ProjectivelyMenger.no_closed_discrete_continuum_collectionwise
---
## Statement

A [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[projectively Menger](../properties/projectively-menger.md) space has no
[closed discrete subset of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Each closed discrete subspace is
[projectively Menger](projective-closed-discrete-normal-collectionwise-hausdorff.md), so its
[size is below the continuum](projectively-menger-discrete-implies-cardinality-less-than-c.md). $\blacksquare$
