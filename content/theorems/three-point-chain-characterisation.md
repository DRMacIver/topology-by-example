---
name: The three-point chain
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, t0, hyperconnected, ultraconnected]
spaces: [right-order-reverse-well-ordered]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_chain
---
## Statement

Every hyperconnected ultraconnected three-point $T_0$ space is homeomorphic to the
[three-point chain with the right order topology](../spaces/right-order-reverse-well-ordered/index.md).

## Proof

In a nonempty finite hyperconnected space the intersection of all nonempty open sets is
nonempty, by induction. Choose a point $p$ in this intersection. Dually,
ultraconnectedness gives a point $q$ in every nonempty closed set.
These points are distinct, since a proper nonempty open set contains $p$ and
omits $q$. Such a set exists by $T_0$.

Write $r$ for the third point. The only possible nonempty proper open sets are
$\{p\}$ and $\{p,r\}$. Both occur, since one must distinguish $p$ from $r$
and the other must distinguish $r$ from $q$. These are precisely the proper
nonempty final segments of $q<r<p$. $\blacksquare$
