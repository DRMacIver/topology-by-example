---
name: The closed Thomas plank quadrants
status: lean
lean: TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
order: 10
---
## Statement

Each $P_n$ embeds as a closed subspace of the Thomas corkscrew.

## Proof

The quotient map is continuous and injective on $P_n$. For any closed
$C\subseteq P_n$, the preimage of its image consists of $C$ and copies
of its traces on the two shared edges in the neighbouring planks.
Each of these three sets is closed, since the gluing edges are closed.
The preimage misses full tails at both ends, so it is closed.
Thus the inclusion of $P_n$ is also a closed map. $\blacksquare$
