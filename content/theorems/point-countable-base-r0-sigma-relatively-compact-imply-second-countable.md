---
name: Point-countable bases in σ-relatively compact R₀ spaces
kind: implication
hypotheses: [point-countable-base, r0, sigma-relatively-compact]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasPointCountableBase.secondCountable_of_sigmaRelative
---
## Statement

A [σ-relatively compact](../properties/sigma-relatively-compact.md)
[R₀ space](../properties/r0.md) with a
[point-countable base](../properties/point-countable-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Write $X=\bigcup_{n\in\mathbb N}A_n$ with each $A_n$ compact relative to
$X$. Given $x\in X$, choose $n$ with $x\in A_n$. Every open cover of
$X$ has a finite subfamily covering $A_n$. Hence the family of sets
$A_n$ satisfies the [finite subcover criterion](point-countable-base-finite-subcovers.md),
so the given base is countable. $\blacksquare$
