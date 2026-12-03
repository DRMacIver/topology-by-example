---
value: false
status: lean
lean: TopologyByExample.ClosureComplementSubsets.not_locallyConnected_original
---
## Proof

The set $U = A \cap (7, 8) = \mathbb{Q} \cap (7, 8)$ is open in $A$. Every two distinct points of $U$ are separated by an irrational number between them, so $U$ is totally disconnected; moreover, $U$ has no isolated point and is therefore not discrete. If $A$ were locally connected, its open subspace $U$ would also be locally connected, hence discrete (since [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)), a contradiction. $\blacksquare$
