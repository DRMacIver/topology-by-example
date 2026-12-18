---
name: The three-point excluded point topology
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, t0, ultraconnected, ~hyperconnected]
spaces: [excluded-point-countable]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_excluded
---
## Statement

Every ultraconnected three-point $T_0$ space which fails hyperconnectedness is
homeomorphic to the [three-point excluded point space](../spaces/excluded-point-countable/index.md).

## Proof

Since there are only finitely many closed sets, ultraconnectedness gives a point
$q$ in every nonempty closed set. Every proper open set omits $q$. Two
disjoint nonempty open sets must therefore be the singletons of the two
remaining points. Their union is open too, giving all subsets that omit $q$. $\blacksquare$
