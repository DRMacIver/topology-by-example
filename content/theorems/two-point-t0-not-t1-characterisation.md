---
name: The two-point T₀ space which fails T₁
kind: characterisation
hypotheses: [nondegenerate, ~at-least-three-points, t0, ~t1]
spaces: [sierpinski-space]
status: lean
lean: TopologyByExample.SmallCardinalities.pair_sierpinski
---
## Statement

Every two-point $T_0$ space which fails $T_1$ is homeomorphic to
[Sierpiński space](../spaces/sierpinski-space/index.md).

## Proof

An open set distinguishing the points is a singleton. If the other singleton were
open too, both singletons would be closed. Sending the point of the unique open
singleton to $1$ gives the required homeomorphism. $\blacksquare$
