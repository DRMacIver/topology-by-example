---
name: The closed plank quadrants
status: lean
lean: TopologyByExample.TychonoffCorkscrew.closedEmbedding_chart
order: 10
---
## Statement

For each integer $n$ the canonical map from $P_n$ into the corkscrew is a
closed embedding.

## Proof

No two distinct points of a single quadrant are identified. Let $F$ be
closed in $P_n$. After the identifications its preimage in $P_n$ is $F$.
In each of the two adjacent planks the preimage is the corresponding
part of $F$ on the shared edge, which is closed there. The preimage is
empty in every other plank, and both ends have tails disjoint from it.
Thus the image of $F$ is closed in the quotient. The inclusion is
continuous and injective, and it maps closed sets to closed sets. $\blacksquare$
