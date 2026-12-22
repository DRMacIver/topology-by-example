---
name: 'A rank strategy for scattered spaces'
kind: implication
hypotheses: [scattered]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.scattered
cross_ids:
  pi-base: [T000317]
---
## Statement

Every scattered space is strongly Choquet.

## Proof

Repeatedly remove the isolated points of the remaining subspace,
taking intersections at limit stages. This process exhausts the
space, since a nonempty remainder always has an isolated point.
Give each point the ordinal rank of the stage at which it is removed.

Respond to a marked neighbourhood by shrinking it about the marked
point so that every other point has strictly smaller rank. This is
possible by isolation at the corresponding stage. Once the minimum
rank of the marked points in a play is attained, the marked point
cannot change. It belongs to every neighbourhood in the play.
$\blacksquare$
