---
name: 'Bounded ordinal tests'
order: 21
status: lean
lean: TopologyByExample.FiniteTests.bounded_iff
---
## Statement

Take $Y=I=\omega_1$. Let $p_i(y)=y$ for $y<i$ and give every
$y\ge i$ a common extra symbol. A cut is separated by finite test
sets if and only if one side is countable.

## Proof

*Sufficiency.* Choose a test index larger than every ordinal on
the countable side. That test alone separates the cut.

*Necessity.* Each test eventually returns the extra symbol.
Two uncountable sides would both be cofinal, contradicting the
[cofinal cut obstruction](cofinal-cuts.md). $\blacksquare$
