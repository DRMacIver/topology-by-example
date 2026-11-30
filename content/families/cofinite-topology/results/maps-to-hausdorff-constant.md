---
name: Continuous maps to Hausdorff spaces are constant
status: lean
lean: TopologyByExample.CofiniteTopology.eq_of_continuous
when: [infinite]
order: 7
---
## Statement

Let $X$ be infinite, let $Y$ be a [Hausdorff](../../../properties/t2.md) space and
$f : X \to Y$ a continuous map. Then $f(x) = f(y)$ for all $x, y \in X$.

## Proof

Suppose $f(x) \ne f(y)$, and choose disjoint open sets $V \ni f(x)$ and
$W \ni f(y)$. Then $f^{-1}(V)$ and $f^{-1}(W)$ are disjoint nonempty open sets,
which is impossible, since [any two nonempty open sets meet](open-sets-meet.md).
$\blacksquare$
