---
name: Testing sequentially closed sets on hereditarily Lindelöf compact subspaces
kind: general
concerns:
  properties: [hereditarily-lindelof, compact, sequential]
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_of_compact
---
## Statement

Suppose every compact subspace of $X$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
If $A\subseteq X$ is sequentially closed and $C\subseteq X$ is
compact, then $A\cap C$ is compact. Every sequence in $A\cap C$ has
a subsequence all of whose cluster points in $C$ belong to $A\cap C$.

## Proof

The inclusion of $C$ in $X$ is continuous, so $A\cap C$ is
sequentially closed in $C$. Apply the
[compact intersection lemma](sequentially-closed-compact-intersections.md)
in the space $C$, taking $C$ itself as the compact set. $\blacksquare$
