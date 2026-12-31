---
name: 'A nonzero character vanishing on a given compact set'
order: 10
status: lean
lean: TopologyByExample.Alpha.CompactDual.annihilate
---
## Statement

For each compact subset $K$ of the [group $G$](../index.md)
there is a nonzero continuous homomorphism
$\chi:G\to\mathbb Z/2\mathbb Z$ vanishing on $K$.

## Proof

Take a [block $K_E$ containing $K$](blocks.md).
In the [final matrix](construction.md) some initial row $n$ is
[rich for $K_E$](detection.md). Thus a continuous character of the
ambient cube vanishes on $K_E$ and takes value one on some $e_{nl}$.
Its restriction to $G$ has both properties. $\blacksquare$
