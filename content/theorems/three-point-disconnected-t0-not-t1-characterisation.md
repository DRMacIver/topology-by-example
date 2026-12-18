---
name: A point and a Sierpiński pair
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, t0, ~t1, ~connected]
spaces: [point-plus-sierpinski]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_sierpinski
---
## Statement

Every disconnected three-point $T_0$ space which fails $T_1$ is homeomorphic to the
[sum of a point and Sierpiński space](../spaces/point-plus-sierpinski/index.md).

## Proof

A separation splits off a singleton and leaves a clopen pair. The pair inherits
$T_0$ and fails $T_1$, since otherwise the whole sum would be $T_1$.
It is therefore [Sierpiński space](two-point-t0-not-t1-characterisation.md). $\blacksquare$
