---
name: 'If a countable power is of second category, so is the space'
kind: transfer
operator: countable-power
clauses:
  - [~result.second-category, arg1.second-category]
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_pi_nat
---
## Statement

If $X^{\mathbb{N}}$ is [of second category](../properties/second-category.md), then $X$ is of second category.

## Proof

A set is *nowhere dense* if its closure has empty interior, and a space is of second category if it is not the union of countably many nowhere dense subsets. Let $\pi_0 : X^{\mathbb{N}} \to X$ be the first projection. It is continuous, and it is open: the image of a nonempty basic open set $\prod_n U_n$ is $U_0$.

Suppose that $X$ is not of second category, and write $X = \bigcup_k A_k$ with each $A_k$ nowhere dense in $X$. Then $X^{\mathbb{N}} = \bigcup_k \pi_0^{-1}(A_k)$. Each $\pi_0^{-1}(A_k)$ is nowhere dense: its closure lies in the closed set $\pi_0^{-1}(\overline{A_k})$, and if a nonempty open set $W$ lay in $\pi_0^{-1}(\overline{A_k})$, then $\pi_0(W)$ would be a nonempty open set contained in $\overline{A_k}$. So $X^{\mathbb{N}}$ is not of second category. $\blacksquare$
