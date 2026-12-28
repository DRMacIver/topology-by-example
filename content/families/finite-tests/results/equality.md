---
name: 'Equality tests'
order: 20
status: lean
lean: TopologyByExample.FiniteTests.equality_iff
---
## Statement

On an uncountable $Y$, let $I=Y$, $K=\{0,1\}$ and
$p_i(y)=1$ exactly for $y=i$. A cut is separated by finite test
sets if and only if one of its sides is finite.

## Proof

*Sufficiency.* Use that finite side as the set of tests at every tip.

*Necessity.* Choose the countable set of tests $L$ in the
[cut criterion](cut-support.md). Take $x\notin L$. Some finite
$J\subseteq L$ determines the side of $x$. Every tip outside $J$
agrees with $x$ on those tests, so the other side is finite. $\blacksquare$
