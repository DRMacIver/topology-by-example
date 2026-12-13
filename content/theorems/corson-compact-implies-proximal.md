---
name: Corson compact spaces are proximal
kind: implication
hypotheses:
- corson-compact
conclusion: proximal
status: lean
lean: TopologyByExample.PointGames.corson_proximal
cross_ids:
  pi-base:
  - T000178
---
## Statement

Corson compact spaces are proximal.

## Proof

In the additive group of countably supported real functions with the product subspace topology, enumerate the support of each point. In round $n$, require differences less than $1/(n+1)$ on the first $n$ coordinates of the support lists of all earlier points. This tests only finitely many coordinates. If $z$ belongs to all the balls, the sequence converges coordinatewise to $z$ on the union of the supports and to zero elsewhere. That limit has countable support, so the group is proximal.

The compact image of a Corson compact space in this group is closed. Restrict the strategy and the uniformity to the image. Any point in all the restricted balls lies in the original balls, so the sequence converges, and closedness keeps its limit in the image. $\blacksquare$
