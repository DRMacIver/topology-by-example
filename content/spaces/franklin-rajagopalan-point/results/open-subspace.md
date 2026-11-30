---
name: The Franklin–Rajagopalan space is an open subspace
status: lean
lean: TopologyByExample.FranklinRajagopalanPoint.isOpenEmbedding_some
order: 1
---
## Statement

The set $X$ is open in $Z$, and the subspace topology on $X$ is the topology of the
Franklin–Rajagopalan space.

## Proof

The set $X$ is open, since $X \cap X = X$ is open in $X$ and $\infty \notin X$. A set
$U \subseteq X$ open in $X$ is open in $Z$, by the definition, since $\infty \notin U$.
Conversely, for $V$ open in $Z$ the set $V \cap X$ is open in $X$, by the definition.
So the open sets of the subspace $X$ are exactly the open sets of the
Franklin–Rajagopalan space. $\blacksquare$
