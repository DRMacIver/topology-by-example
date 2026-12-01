---
name: Absence of isolated points
status: lean
lean: TopologyByExample.CompleteErdos.not_isOpen_singleton
---
## Statement

No singleton in $E_c$ is open.

## Proof

The finite-support points are dense by truncation. The strictly positive reciprocal-coordinate points are dense by the [closure theorem](positive-closure.md). These two subsets are disjoint. Every dense subset contains every isolated point, so an isolated point would have to lie in both. $\blacksquare$
