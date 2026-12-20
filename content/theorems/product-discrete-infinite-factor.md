---
name: An infinite discrete space times a nonempty space has an uncountable homeomorphism group with an element of infinite order
kind: transfer
operator: product
conditions:
- arg2.nonempty
clauses:
- - ~arg1.discrete
  - ~result.countable-homeomorphism-group
  - arg1.finite
- - ~arg1.discrete
  - ~result.torsion-homeomorphism-group
  - arg1.finite
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_infinite_factor
---
## Statement

Let $D$ be an infinite [discrete](../properties/discrete.md) space and $X$ a nonempty space. Then $D \times X$ has neither a [countable](../properties/countable-homeomorphism-group.md) nor a [torsion](../properties/torsion-homeomorphism-group.md) homeomorphism group.

## Proof

Every permutation $\sigma$ of $D$ gives the homeomorphism $(d, x) \mapsto (\sigma(d), x)$ of $D \times X$, and distinct permutations give distinct homeomorphisms because $X$ is nonempty. Choose countably many disjoint pairs in $D$. Swapping the pairs in any subfamily and fixing all remaining points gives uncountably many distinct permutations. Shifting a copy of $\mathbb{Z}$ in $D$ by one and fixing its complement gives an element of infinite order. $\blacksquare$
