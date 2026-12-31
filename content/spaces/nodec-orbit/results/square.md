---
name: 'No nonempty open part of the square is normal or countably paracompact'
order: 5
status: lean
lean: TopologyByExample.NodecOrbit.example_square
---
## Statement

Let $X$ be [the space](../index.md). No nonempty open subspace of $X^2$ is
[normal](../../../properties/normal.md) or
[countably paracompact](../../../properties/countably-paracompact.md).

## Proof

The square is separable, since $X$ is separable. Every open
subspace is therefore separable. By the [extent calculation](extent.md)
each nonempty one contains a closed discrete set of size continuum.
Jones's lemma rules out both
[normality](../../../theorems/jones-lemma-implies-not-normal.md)
and [countable paracompactness](../../../theorems/jones-lemma-implies-not-countably-paracompact.md). $\blacksquare$
