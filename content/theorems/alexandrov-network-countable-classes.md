---
name: Networks in Alexandrov spaces with countable indistinguishability classes
kind: general
concerns:
  properties: [alexandrov, countable-network, weight-at-most-c]
status: lean
lean: TopologyByExample.NetworkMultiplicity.alexandrov_bound
---
## Statement

Let $X$ be an [Alexandrov space](../properties/alexandrov.md) in which
each class of topologically indistinguishable points is countable.
If $\kappa$ is an infinite cardinal and $X$ has a
[network](../properties/countable-network.md) of size at most $\kappa$,
then $|X| \leq \kappa$.

## Proof

For each $x \in X$, choose a network member $N_x$ containing $x$ and
contained in the least open neighbourhood of $x$. If $N_x = N_y$, every
open neighbourhood of $x$ contains $y$, and conversely. Thus at most
countably many points can have the same chosen network member. It follows
that $|X| \leq \kappa \cdot \aleph_0 = \kappa$. $\blacksquare$
