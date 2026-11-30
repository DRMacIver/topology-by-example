---
name: Indiscrete spaces are second countable
kind: implication
hypotheses: [indiscrete]
conclusion: second-countable
status: lean
lean: instance
cross_ids:
  pi-base: [T000251, T000450]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[second countable](../properties/second-countable.md).

## Proof

The only open sets of an indiscrete space $X$ are $\emptyset$ and $X$. Each is a
union of members of the family $\{X\}$, the empty set being the union of the
empty subfamily. So $\{X\}$ is a countable base. $\blacksquare$
