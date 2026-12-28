---
name: Continuous real images of almost P-spaces with the countable chain condition
kind: implication
hypotheses: [almost-p-space, countable-chain-condition]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.AlmostPSpace.functionallyCountable
---
## Statement

An [almost P-space](../properties/almost-p-space.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. Each fibre is a $G_\delta$ set,
so for each $y\in f(X)$ the interior of $f^{-1}\{y\}$ is nonempty.
These interiors are pairwise disjoint open sets. Thus $f(X)$ is
countable. The argument works for any target in which singletons
are $G_\delta$ sets. $\blacksquare$
