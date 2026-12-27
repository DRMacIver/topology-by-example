---
name: 'Tallness of the nowhere dense ideal'
order: 11
status: lean
lean: TopologyByExample.IdealPoint.nowhere_tall
---
## Statement

The nowhere dense ideal of any countable crowded first countable
Hausdorff space is tall.

## Proof

Let $A$ be infinite. If $A$ is nowhere dense, take $A$ itself.
Otherwise $A$ is dense in a nonempty open set $U$. Fix $x\in U$.
Every neighbourhood of $x$ meets $A$ infinitely often, since
a finite set is closed and contains no nonempty open set.
Take a sequence in $A\setminus\{x\}$ converging to $x$.
Its range is infinite and is locally finite at each of its own
points by Hausdorff separation from $x$. The
[local test](locally-finite.md) applies. $\blacksquare$
