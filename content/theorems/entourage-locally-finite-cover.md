---
name: Locally finite covers with small closures
kind: general
concerns:
  properties: [proximal, collectionwise-normal]
status: lean
lean: TopologyByExample.ProximalSpace.small_cover
---
## Statement

For each entourage $D$ of a uniform space $X$ there is a locally finite
open cover $\mathcal V$ such that
$\overline V\times\overline V\subseteq D$ for every $V\in\mathcal V$.

## Proof

Starting with $D$, choose successively symmetric entourages, the
relational square of each contained in its predecessor. They form a base
for a coarser uniformity which still contains $D$. This uniformity is
pseudometrizable because it has a countable base.

In the coarser uniformity choose a symmetric entourage $B$ with
$B\circ B\subseteq D$ and a closed entourage $A\subseteq B$. The interiors
of the sections $A[x]$ cover $X$. By paracompactness in the pseudometric
topology, take a locally finite open refinement. Each member has closure
in some $A[x]$ and therefore has the required property. Passing back to
the original finer topology preserves openness and local finiteness and
can only decrease the closures. $\blacksquare$
