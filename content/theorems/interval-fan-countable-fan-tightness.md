---
name: Countable fan tightness of an interval fan forces a finite base
kind: transfer
operator: interval-fan
clauses:
  - [~result.countable-fan-tightness, arg1.finite]
status: lean
lean: TopologyByExample.IntervalFan.finite_of_fan
---
## Statement

If the [interval fan](../operators/interval-fan.md) $F(X)$ has
[countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [finite](../properties/finite.md).

## Proof

If $X$ is infinite, choose distinct $x_n\in X$. The apex lies in the
closure of $A_n=e_{x_n}((0,1))$ for every $n$. Given any choice of
finite $B_n\subseteq A_n$, the union misses the base, has finite trace
on each interval and does not contain the apex. Hence the union is
closed in the fan and its closure misses the apex. $\blacksquare$
