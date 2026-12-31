---
name: 'An interval fan with $\alpha_4$ has finite base'
kind: transfer
operator: interval-fan
clauses:
  - [~result.alpha-4, arg1.finite]
status: lean
lean: TopologyByExample.IntervalFan.finite_of_four
---
## Statement

If the [interval fan](../operators/interval-fan.md) $F(X)$ has
[$\alpha_4$](../properties/alpha-4.md), then $X$ is
[finite](../properties/finite.md).

## Proof

Otherwise choose distinct $x_n\in X$ and a sequence of heights
$t_m\in(0,1)$ increasing to $1$. For each $n$, the points
$e_{x_n}(t_m)$ tend to the apex. If the fan had $\alpha_4$, the
[diagonal subsequence theorem](alpha-4-subsequence-diagonal.md)
would give a sequence of these points converging to the apex with
strictly increasing row indices.

The range of such a sequence misses the apex and the base and has
at most one point in each interval. It is therefore closed by the
definition of the fan. This contradicts convergence to the apex.
$\blacksquare$
