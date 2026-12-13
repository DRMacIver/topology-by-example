---
name: A closed copy of Baire space
status: lean
lean: TopologyByExample.Pol.isClosedEmbedding_baire
---
## Statement

The map
$$
f \longmapsto (\omega,f(0),f(1),\ldots)
$$
embeds [Baire space](../../baire-space/index.md) as a closed subspace of Pol's space.

## Proof

In the product topology the map is an embedding, with inverse on its image
given by dropping the first coordinate. Each coordinate restriction in the
description of the image is closed since the factors are discrete, so the
image is closed and remains closed in the finer topology.

For $\xi \leq \omega$ the set $B_\xi$ misses the image, and for $\xi > \omega$
it contains the entire image. Thus adjoining these open sets leaves the
subspace topology unchanged. $\blacksquare$
