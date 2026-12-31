---
name: 'Projectively Hurewicz subspaces of finite powers are countable'
order: 7
status: lean
lean: TopologyByExample.SplitLuzin.example_projective
---
## Statement

Let $X$ be the [split Luzin subgroup](../index.md).
Every [projectively Hurewicz](../../../properties/projectively-hurewicz.md)
subspace of every finite power of $X$ is countable.

## Proof

For each coordinate compose projection to that coordinate with the
label map to $\mathbb R$. If the image were uncountable, it would
be a Luzin set. Such a set
[fails to be Hurewicz](../../../theorems/luzin-not-hurewicz.md),
contradicting the hypothesis. Thus each coordinate has only countably
many labels and hence countably many possible values. A finite
product of countable sets is countable. $\blacksquare$
