---
name: The nonindiscrete three-point space without isolated points
kind: characterisation
hypotheses: [at-least-three-points, ~at-least-four-points, ~indiscrete, ~has-isolated-point]
spaces: [indiscrete-pair-open-extension]
status: lean
lean: TopologyByExample.SmallCardinalities.triple_open
---
## Statement

Every nonindiscrete three-point space without isolated points is homeomorphic to the
[open extension of the indiscrete pair](../spaces/indiscrete-pair-open-extension/index.md).

## Proof

There is a nonempty proper open set, and every such set is a pair. Two distinct
pairs would intersect in an open singleton. Hence just one pair is open. $\blacksquare$
