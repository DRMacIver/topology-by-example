---
name: Connected three-point spaces are hyperconnected or ultraconnected
kind: implication
hypotheses: [at-least-three-points, ~at-least-four-points, connected, ~hyperconnected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.SmallCardinalities.triple_extremes
---
## Statement

Every connected three-point space is hyperconnected or ultraconnected.

## Proof

Suppose there are disjoint nonempty open sets. They cannot cover the space, so
both are singletons. Any disjoint nonempty closed sets would likewise have to be
singletons. Among three points, one would then have a singleton both open and
closed, contradicting connectedness. $\blacksquare$
