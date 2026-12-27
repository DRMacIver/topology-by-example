---
name: "A hyperconnected ultraconnected T₀ nodec space has at most two points"
kind: implication
hypotheses: [hyperconnected, ultraconnected, t0, nodec]
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.NodecSpace.small_of_preirreducible_ultraconnected
---
## Statement

Let $X$ be [hyperconnected](../properties/hyperconnected.md) and
[ultraconnected](../properties/ultraconnected.md). If $X$ is [$T_0$](../properties/t0.md) and [nodec](../properties/nodec.md),
then it has [fewer than three points](../properties/at-least-three-points.md).

## Proof

Any two nonempty closed sets intersect, so at most one singleton is closed.
If a singleton is not closed, it cannot be nowhere dense. The interior of its closure is then a nonempty open set and hence dense. Thus the singleton itself is dense. In a $T_0$ space distinct points have distinct closures, so at most one singleton can be dense. $\blacksquare$
