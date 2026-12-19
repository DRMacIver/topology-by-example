---
name: Products with an infinite discrete factor have large homeomorphism groups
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

Every permutation $\sigma$ of $D$ gives the homeomorphism $(d, x) \mapsto (\sigma(d), x)$ of $D \times X$, and distinct permutations give distinct homeomorphisms because $X$ is nonempty. An infinite set has $2^{|D|} > \aleph_0$ permutations, so the homeomorphism group is uncountable; and an infinite set carries a permutation with no positive power equal to the identity (shift a copy of $\mathbb{Z}$ inside $D$ and fix the rest), so the group is not torsion. $\blacksquare$
