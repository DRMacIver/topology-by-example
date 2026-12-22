---
name: Door spaces omit $\beta\mathbb N$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~door
status: lean
lean: TopologyByExample.ContainsBetaNat.not_door
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) is not a [door space](../properties/door.md).

## Proof

The door property passes to subspaces by taking intersections. A Hausdorff
door space has at most one non-isolated point. Indeed, take disjoint
open neighbourhoods $U,V$ of two non-isolated points $x,y$, respectively.
Then $\{x\}\cup(V\setminus\{y\})$ is neither open at $x$ nor closed at $y$.
A space with at most one non-isolated point is scattered, whereas
[$\beta\mathbb N$ is not](../spaces/stone-cech-naturals/scattered.md). $\blacksquare$
