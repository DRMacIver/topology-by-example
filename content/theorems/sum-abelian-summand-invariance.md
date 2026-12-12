---
name: Distinguishing summands by commutativity of their homeomorphism groups
kind: general
concerns:
  properties: [connected, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.sum_preserves_inl_of_nonabelian_abelian
---
## Statement

Suppose $X$ is [connected](../properties/connected.md), $\operatorname{Homeo}(X)$ is nonabelian and $\operatorname{Homeo}(Y)$ is [abelian](../properties/abelian-homeomorphism-group.md).
Then every homeomorphism of the [sum](../operators/sum.md) $X\sqcup Y$ onto itself preserves both summands.

## Proof

Let $h$ be such a homeomorphism. Since $X$ is connected, its image lies entirely in one of the two clopen summands. If $h(X)\subseteq Y$, then $h(X)$ is clopen in $Y$. Conjugating two noncommuting homeomorphisms of $X$ by $h|_X$ gives two noncommuting homeomorphisms of $h(X)$. They extend by the identity to noncommuting homeomorphisms of $Y$, a contradiction.

Thus $h(X)\subseteq X$. Applying the same argument to $h^{-1}$ gives equality, and $h$ also preserves the complement $Y$. $\blacksquare$
