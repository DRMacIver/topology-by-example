---
name: "The two-pole extension of a separable space is not countable dense homogeneous"
kind: transfer
operator: two-pole-extension
conditions:
- arg1.nonempty
clauses:
- - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.twoPoleExtension_cdh
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md) space. Then its [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

A set containing a countable dense subset $D_0$ of $X$ is dense, because every open set that contains a new point contains all of $X$. So $D_0$ and $D_0 \cup \{p\}$ are countable dense subsets of $S(X)$. The poles are exactly the closed points of $S(X)$, since every open set containing a pole contains $X$; so every homeomorphism permutes the poles and maps $X$ onto itself, so no homeomorphism carries $D_0$ onto $D_0 \cup \{p\}$. $\blacksquare$
