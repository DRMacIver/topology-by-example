---
name: Maps from separable spaces into spaces with upward directed specialisation
kind: general
concerns: {properties: [separable, weakly-contractible]}
status: lean
lean: TopologyByExample.DirectedSpecialization.nullhomotopic_of_separable
---
## Statement

If $X$ is nonempty and any two points have a common upper
bound in the [specialisation preorder](directed-specialisation-countable-limits.md),
every continuous map $f:Y\to X$ from a
[separable](../properties/separable.md) space is homotopic
to a constant map.

## Proof

Choose a countable dense subset $D$ of $Y$. By continuity
$f(Y)\subseteq\overline{f(D)}$. Take a
[curve converging to every point of this closure](directed-specialisation-countable-limits.md)
and use it to [contract $f$](common-limit-map-contraction.md).
$\blacksquare$
