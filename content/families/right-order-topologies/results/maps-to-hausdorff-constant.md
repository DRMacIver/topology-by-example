---
name: Continuous maps into Hausdorff spaces are constant
status: lean
lean: Topology.IsUpper.eq_of_continuous
order: 5
---
## Statement

Let $X$ be a linearly ordered set with its right order topology, $Y$ a Hausdorff space and
$f \colon X \to Y$ a continuous map. Then $f(x) = f(y)$ for all $x, y \in X$.

## Proof

Suppose $f(x) \ne f(y)$, and choose disjoint open sets $U \ni f(x)$ and $V \ni f(y)$ in $Y$. Then
$f^{-1}(U)$ and $f^{-1}(V)$ are open in $X$, nonempty (they contain $x$ and $y$) and disjoint,
which contradicts the result that [any two nonempty open sets meet](open-sets-meet.md).
$\blacksquare$
