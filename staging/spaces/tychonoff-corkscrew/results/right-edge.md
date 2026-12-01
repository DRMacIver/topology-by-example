---
name: A closed infinite discrete edge
status: lean
lean: TopologyByExample.TychonoffCorkscrew.closedEmbedding_rightEdge
order: 15
---
## Statement

The right edge of a single plank quadrant is a closed subspace homeomorphic
to the discrete natural numbers.

## Proof

In the deleted plank the right edge is the inverse image of the closed
singleton $\{\omega_1\}$ under the first projection. Its second coordinates
are precisely the finite ordinals $n$, each isolated by its height.
The [closed embedding of the quadrant](closed-plank.md) preserves the
subspace topology and closedness of this edge. $\blacksquare$
