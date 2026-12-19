---
value: true
status: lean
lean: TopologyByExample.CoveredLadder.closed_retracts
lean_proof: TopologyByExample.CoveredLadder.closed_retracts true
---
Let $f$ be a retraction. Its fibres are closed by [$T_1$](t1.md)
and hence closed in the original topology. If $f$ has countable
range, some fibre is uncountable and therefore the
[whole space](../stationary-limits/results/closed-countable.md).

Otherwise fix $x$ and take a
[ladder](../stationary-limits/results/ladders.md) in the range of
$f$ avoiding $f(x)$, with supremum $b>\max(a,f(x))$ and label $x$.
Its terms converge to $x$ and are fixed, so also converge to $f(x)$.
The terms together with $b$ and $x$ form a closed set even in
the [cofinite ladder topology](../cofinite-ladder/closed-retracts.md),
since $b\ne a$. Therefore $f(x)$ belongs to this set and must be $x$.
In either case the range is closed. $\blacksquare$
