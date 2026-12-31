---
name: 'First countability from weak first countability in well-filtered hereditarily paracompact $T_1$ Fréchet–Urysohn spaces'
kind: implication
hypotheses: [hereditarily-paracompact, well-filtered, t1, weakly-first-countable, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.FiniteLimits.first
lean_proof: >-
  @TopologyByExample.WeakLimits.FiniteLimits.first X t h3 h4 h5
  (@TopologyByExample.WeakLimits.finiteLimits_of_paracompact X t h1 h2 h3)
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space that is
[well-filtered](../properties/well-filtered.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md) and
[$T_1$](../properties/t1.md) is [first countable](../properties/first-countable.md).

## Proof

By the [weak base argument](weak-hereditarily-paracompact-filtered-alpha-1.md)
each weak basic set at $x$ contains almost all points of any set
converging to $x$. If it were not a neighbourhood, a sequence from
its complement would converge to $x$. This sequence has infinite
range since finite sets are closed, a contradiction. Thus the weak
basic sets form a neighbourhood base. $\blacksquare$
