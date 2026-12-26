---
name: "Countable $k$-networks in powers of regular spaces"
kind: transfer
operator: countable-power
clauses:
  - [~arg1.regular, ~arg1.countable-k-network, result.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.power
lean_proof: "fun h₁ h₂ ↦ TopologyByExample.CountableKNetwork.power"
---
## Statement

If $X$ is [regular](../properties/regular.md) and has a
[countable $k$-network](../properties/countable-k-network.md), its
[countable power](../operators/countable-power.md) has a countable $k$-network.

## Proof

The power is regular, so all its compact subspaces are regular.

Close the network under finite unions. Take the countable family of
cylinders imposing membership in these sets on finitely many coordinates.
For a compact set $K$ inside an open set $U$, first take around each point
of $K$ a basic open cylinder inside $U$. Shrink within $K$ to a closed
neighbourhood. Its projections are compact, so on each restricted coordinate
a finite union of network members covers the projection inside the prescribed
open set. This produces one cylinder from the family covering the
neighbourhood inside $U$. Compactness of $K$ gives a finite cover. $\blacksquare$
