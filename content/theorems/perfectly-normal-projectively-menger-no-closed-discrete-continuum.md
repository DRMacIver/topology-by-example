---
name: Closed discrete sets in perfectly normal projectively Menger spaces
kind: implication
hypotheses: [perfectly-normal, projectively-menger]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ProjectivelyMenger.no_closed_discrete_continuum_perfect
---
## Statement

A [perfectly normal](../properties/perfectly-normal.md)
[projectively Menger](../properties/projectively-menger.md) space has no
[closed discrete subset of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Each closed discrete subspace is
[projectively Menger](projective-closed-gdelta-normal.md), so its
[size is below the continuum](projectively-menger-discrete-implies-cardinality-less-than-c.md). $\blacksquare$
