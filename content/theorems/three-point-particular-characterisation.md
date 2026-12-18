---
name: The three-point particular point topology
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, t0, hyperconnected, ~ultraconnected]
spaces: [particular-point-finite]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_particular
---
## Statement

Every hyperconnected three-point $T_0$ space which fails ultraconnectedness is
homeomorphic to the [three-point particular point space](../spaces/particular-point-finite/index.md).

## Proof

Since there are only finitely many open sets, hyperconnectedness gives a point $p$
in every nonempty open set. Two disjoint nonempty closed sets both omit $p$,
since each has nonempty open complement. They must therefore be the two
singletons distinct from $\{p\}$. Their complements and the intersection of
those complements give every proper subset containing $p$. $\blacksquare$
