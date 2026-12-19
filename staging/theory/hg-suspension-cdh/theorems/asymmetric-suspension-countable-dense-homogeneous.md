---
name: "The asymmetric suspension of a separable space is not countable dense homogeneous"
kind: transfer
operator: asymmetric-suspension
conditions:
- arg1.nonempty
clauses:
- - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.DecoratedSuspension.asymmetricSuspension_cdh
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md) space. Then its [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

A set containing a countable dense subset $D_0$ of $X$ is dense, because every open set that contains a new point contains all of $X$. So $D_0$ and $D_0 \cup \{p\}$ are countable dense subsets of $S_{\mathrm{asym}}(X)$. Every homeomorphism of $S_{\mathrm{asym}}(X)$ maps $X$ onto itself: the bottom points of the two decorating posets are the only closed points, so a homeomorphism permutes them, and the points of $X$ are exactly the points whose closure contains both of them; so no homeomorphism carries $D_0$ onto $D_0 \cup \{p\}$. $\blacksquare$
