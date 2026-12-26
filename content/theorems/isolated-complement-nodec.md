---
name: 'Nodec spaces with a dense complement of isolated points'
kind: general
concerns:
  properties: [nodec, discrete]
status: lean
lean: TopologyByExample.NodecSpace.iff_of_isClosedEmbedding
---
## Statement

Let $F$ be a closed subspace of $X$ whose complement is dense and
consists of isolated points. Then $X$ is [nodec](../properties/nodec.md)
if and only if $F$ is [discrete](../properties/discrete.md).

## Proof

Every subset of $F$ is nowhere dense, so the nodec condition forces
all such subsets to be closed. Conversely, no nowhere dense set can
contain an isolated point. If $F$ is discrete, any such set is therefore
closed in $F$ and hence in $X$. $\blacksquare$
