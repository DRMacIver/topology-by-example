---
name: Homogeneous spaces with finite neighbourhoods have a partition topology
kind: implication
hypotheses: [locally-finite, homogeneous]
conclusion: partition-topology
status: lean
lean: TopologyByExample.LocallyFiniteSpace.partition_of_homogeneous
---
## Statement

Every [locally finite](../properties/locally-finite.md)
[homogeneous](../properties/homogeneous.md) space has a
[partition topology](../properties/partition-topology.md).

## Proof

Each point $x$ has a least open neighbourhood $U_x$. Indeed, take a finite
open neighbourhood and intersect all open neighbourhoods of $x$ contained
in it. There are only finitely many of them.

A homeomorphism taking $x$ to $y$ carries $U_x$ onto $U_y$, so all these
finite sets have the same size. If $y\in U_x$, then $U_y\subseteq U_x$
and equality follows. Thus the distinct least neighbourhoods partition the
space, and the open sets are exactly their unions. $\blacksquare$
