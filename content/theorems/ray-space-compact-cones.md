---
name: Contractible neighbourhoods of compact sets in arc connected ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [compact, arc-connected, contractible]}
status: lean
lean: TopologyByExample.RayResolution.contractible_neighbourhood_of_compact
---
## Statement

Every [compact](../properties/compact.md) subset $K$ of a
nonempty [arc connected](../properties/arc-connected.md)
[ray space](../operators/ray-resolution.md) is contained
in a [contractible](../properties/contractible.md) open set.

## Proof

Let $U_p$ consist of all rays with label at least $p$. These
sets are open and cover the space. Take finitely many covering
$K$. By [arc connectedness](ray-space-endpoints.md) any two
labels have a common lower bound, so by induction the finitely
many chosen labels have a common lower bound $q$. If there
are no chosen labels take any $q$. Now $K\subseteq U_q$.

The [contraction of a basic neighbourhood](ray-space-local-bases.md)
works on $U_q$ with no bound on the heights. Move each point
of the central ray linearly to height one, and on every strictly
higher ray multiply heights by $1-u$ at time $u<1$, sending
all points to $(q,1)$ at time one. At that last time the
required convergence follows from the common positive bound
on higher rays in each neighbourhood of $(q,1)$. Thus $U_q$
is contractible. $\blacksquare$
