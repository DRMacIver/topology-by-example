---
name: A three-point space with an isolated point and an indistinguishable pair
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, ~t0, connected, has-isolated-point]
spaces: [indiscrete-pair-closed-extension]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_closed
---
## Statement

Every connected three-point space that fails $T_0$ and has an isolated point is
homeomorphic to the [closed extension of the indiscrete pair](../spaces/indiscrete-pair-closed-extension/index.md).

## Proof

The isolated singleton distinguishes its point from each of the other two.
Those two must therefore be indistinguishable. Their pair cannot be open by
connectedness, leaving the isolated singleton as the only nonempty proper
open set. $\blacksquare$
