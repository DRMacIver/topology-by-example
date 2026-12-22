---
name: Continuous images of K-analytic spaces
kind: general
concerns:
  properties: [k-analytic]
status: lean
lean: TopologyByExample.CompactlyAnalytic.image
---
## Statement

If $p:X\to Y$ is a continuous surjection and $X$ is [K-analytic](../properties/k-analytic.md), then so is $Y$.

## Proof

Let $(K_f)$ be a family of compact sets for $X$ as in the definition. The sets $p(K_f)$ are compact and cover $Y$. If
$p(K_f)$ is contained in an open set $U$, then $K_f\subseteq p^{-1}(U)$. So $K_g\subseteq p^{-1}(U)$, and hence $p(K_g)\subseteq U$, for all $g$ near
$f$. $\blacksquare$
