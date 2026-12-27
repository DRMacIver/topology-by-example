---
name: Functional countability and inducing surjections
kind: general
concerns: {properties: [functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.induced_iff
---
## Statement

Suppose $p\colon X\to Y$ is onto and the open sets of $X$ are exactly
the inverse images of open sets of $Y$. Then $X$ is [functionally countable](../properties/functionally-countable.md) if and only if $Y$ is.

## Proof

One direction follows by [continuous images](functionally-countable-continuous-images.md).
Conversely choose a right inverse $s$ to $p$. It is continuous since
$s^{-1}(p^{-1}(U))=U$ for every open $U\subseteq Y$. For $x\in X$ the points
$x$ and $s(p(x))$ belong to exactly the same open sets, so a continuous
real function $f$ takes the same value at them. Thus $f$ has the same
range as $f\circ s$, which is countable when $Y$ is functionally countable. $\blacksquare$
