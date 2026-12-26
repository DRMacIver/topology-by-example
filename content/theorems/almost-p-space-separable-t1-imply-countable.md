---
name: 'A separable $T_1$ almost P-space is countable'
kind: implication
hypotheses: [t1, separable, almost-p-space]
conclusion: countable
status: lean
lean: TopologyByExample.AlmostPSpace.countable
---
## Statement

A [separable](../properties/separable.md)
[$T_1$](../properties/t1.md) [almost P-space](../properties/almost-p-space.md)
is [countable](../properties/countable.md).

## Proof

Let $D$ be a countable dense set. Its complement is a countable
intersection of complements of closed singletons, hence a $G_\delta$ set.
Since $D$ is dense this complement has empty interior. It must be empty. $\blacksquare$
