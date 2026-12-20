---
name: Local connectedness after marking
kind: general
concerns:
  properties: [locally-connected, connected]
status: lean
lean: TopologyByExample.MarkedCoarsening.locallyConnected
---
## Statement

Let $X$ be locally connected with every nonempty open set uncountable.
For $A\subseteq X$, keep precisely the open sets which miss $A$ or have
countable complement. The resulting space $X[A]$ is locally connected.

## Proof

An open set meeting $A$ is connected in $X[A]$. Indeed, in a separation
of this set one of the two open pieces would meet $A$ and therefore
have countable complement. The other piece would be a nonempty countable
open set in $X$. In an open set missing $A$ the entire old subspace
topology is unchanged. Its points still have connected open neighbourhoods
inside that set. $\blacksquare$
