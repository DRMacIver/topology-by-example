---
name: Infinite countable spaces are countably infinite
kind: implication
hypotheses: [countable, ~finite]
conclusion: countably-infinite
status: lean
lean: TopologyByExample.cardinalityAleph0_of_countable_not_finite
cross_ids:
  pi-base: [T000456]
---
## Statement

Every infinite [countable](../properties/countable.md) space is
[countably infinite](../properties/countably-infinite.md).

## Proof

Choose an injection $f \colon X \to \mathbb{N}$. List the elements of $f[X]$
in increasing order, taking the least unused element at each step. The list
continues indefinitely since $f[X]$ is infinite. Every element appears since
only finitely many natural numbers precede it. Taking the unique preimage of
each entry gives a bijection from $\mathbb{N}$ to $X$. $\blacksquare$
