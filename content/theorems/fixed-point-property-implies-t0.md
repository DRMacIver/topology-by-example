---
name: Every space with the fixed point property is T₀
kind: implication
hypotheses: [fixed-point-property]
conclusion: t0
status: lean
lean: TopologyByExample.fixedPointProperty_t0Space
---
## Statement

Every topological space with the [fixed point property](../properties/fixed-point-property.md) is [$T_0$](../properties/t0.md).

## Proof

Suppose $X$ is not $T_0$. Then there exist distinct topologically indistinguishable points $x, y \in X$ (having the same neighbourhoods). Define $f \colon X \to X$ by $f(x) = y$ and $f(z) = x$ for all $z \ne x$. For any open set $U \subseteq X$, since $x$ and $y$ lie in the same open sets, either $\{x, y\} \subseteq U$ (in which case $f^{-1}(U) = X$) or $\{x, y\} \cap U = \varnothing$ (in which case $f^{-1}(U) = \varnothing$). Thus $f$ is continuous, yet $f$ has no fixed point. $\blacksquare$
