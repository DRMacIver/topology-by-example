---
name: The three spaces on two points
kind: characterisation
hypotheses: [nondegenerate, ~at-least-three-points]
spaces: [finite-discrete, two-point-indiscrete, sierpinski-space]
status: lean
lean: TopologyByExample.SmallCardinalities.classify_pair
---
## Statement

Every space with exactly two points is homeomorphic to the
[two-point discrete space](../spaces/finite-discrete/index.md), the
[two-point indiscrete space](../spaces/two-point-indiscrete/index.md)
or [Sierpiński space](../spaces/sierpinski-space/index.md).

## Proof

The empty set and the whole space must be open. If both singletons are
open, the topology is discrete. If neither is open, it is indiscrete.
If exactly one is open, send its point to $1$ and the other to $0$ in
Sierpiński space. This bijection identifies the open sets. $\blacksquare$
