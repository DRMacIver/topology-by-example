---
name: 'Weak first countability gives $\alpha_1$ in well-filtered hereditarily paracompact $T_1$ spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, t1, weakly-first-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.FiniteLimits.alpha
lean_proof: >-
  @TopologyByExample.WeakLimits.FiniteLimits.alpha X t h3 h4
  (@TopologyByExample.WeakLimits.finiteLimits_of_paracompact X t h1 h2 h3)
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md),
[well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every infinite set has only finitely many limits by the
[filter theorem](hereditarily-paracompact-finite-filter-limits.md)
applied to its cofinite filter. Fix a decreasing weak base $B_n(x)$.
If a set converges to $x$ and has infinitely many points outside some
$B_n(x)$, those points still converge to $x$. This contradicts the
[weak base test](weak-indexed-finite-limits.md) for the identity map.

For infinite sets $S_n$ converging to $x$ take
$\bigcup_n(S_n\cap B_n(x))$. It contains almost all of each $S_n$.
Given an open neighbourhood of $x$, all but finitely many terms of
this union lie in it and each remaining term misses it in only
finitely many points. This proves $\alpha_1$. $\blacksquare$
