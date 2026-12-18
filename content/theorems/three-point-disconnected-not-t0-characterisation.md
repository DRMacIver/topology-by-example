---
name: A point and an indiscrete pair
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, ~t0, ~connected]
spaces: [point-plus-indiscrete-pair]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_plus_indiscrete
---
## Statement

Every disconnected three-point space which fails $T_0$ is homeomorphic to the
[sum of a point and an indiscrete pair](../spaces/point-plus-indiscrete-pair/index.md).

## Proof

A separation splits the space into a singleton and a pair. Indistinguishable
points must be on the same side of the separation, so the pair is
[indiscrete](two-point-not-t0-characterisation.md). $\blacksquare$
