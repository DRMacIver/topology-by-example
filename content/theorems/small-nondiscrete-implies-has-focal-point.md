---
name: 'A nondiscrete space with at most two points has a focal point'
kind: implication
hypotheses: [~at-least-three-points, ~discrete]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.NetworkPairs.focal_small
---
## Statement

A nondiscrete space with at most two points has a focal point.

## Proof

A nonisolated point has no singleton neighbourhood. Thus each neighbourhood
of that point has at least two points and must be the whole space. $\blacksquare$
