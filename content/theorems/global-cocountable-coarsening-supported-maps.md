---
name: Moving points within a cocountable open set
kind: general
concerns:
  properties: [strongly-locally-homogeneous, connected, countable]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.stronglyLocallyHomogeneous
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Suppose every nonempty open set of $X$ with countable complement
is connected. Then the
[global cocountable coarsening](../operators/global-cocountable-coarsening.md)
$\mathcal G(X)$ is strongly locally homogeneous.

## Proof

Let $U$ be a nonempty open set of $\mathcal G(X)$. Act on $U$
by all homeomorphisms of $X$ fixing $X\setminus U$ pointwise.
Each orbit is open in $U$ for the old topology, since around
each of its points there is a neighbourhood contained in $U$
whose points can all be reached by homeomorphisms fixing the
outside of that neighbourhood. Connectedness of $U$ in $X$
gives a single orbit. These same permutations are homeomorphisms
of $\mathcal G(X)$ since they preserve openness and countability
of complements in both directions. Thus $U$ itself serves as
the required neighbourhood of any of its points. $\blacksquare$
