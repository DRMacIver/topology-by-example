---
name: "A hyperconnected ultraconnected T₁⁄₂ space has at most two points"
kind: implication
hypotheses: [hyperconnected, ultraconnected, t-half]
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.THalfSpace.small_of_preirreducible_ultraconnected
---
## Statement

Let $X$ be [hyperconnected](../properties/hyperconnected.md) and
[ultraconnected](../properties/ultraconnected.md). If $X$ satisfies [$T_{1/2}$](../properties/t-half.md),
then it has [fewer than three points](../properties/at-least-three-points.md).

## Proof

Any two nonempty closed sets intersect, so at most one singleton is closed.
Every remaining singleton is open. Two nonempty open sets must intersect, so at most one point remains. $\blacksquare$
