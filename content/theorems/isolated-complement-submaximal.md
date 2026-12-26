---
name: 'Submaximality with a dense complement of isolated points'
kind: general
concerns:
  properties: [submaximal, discrete]
status: lean
lean: TopologyByExample.SubmaximalSpace.iff_of_isClosedEmbedding
---
## Statement

Let $F$ be a closed subspace of $X$ whose complement is dense and
consists of isolated points. Then $X$ is [submaximal](../properties/submaximal.md)
if and only if $F$ is [discrete](../properties/discrete.md).

## Proof

The dense sets of $X$ are precisely the sets containing $X\setminus F$.
Thus submaximality says that every subset of $F$ is closed in $X$.
As $F$ is closed, this is equivalent to discreteness of $F$. $\blacksquare$
