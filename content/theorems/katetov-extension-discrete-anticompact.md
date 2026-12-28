---
name: Compact subsets of Katětov extensions of discrete spaces
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, result.anticompact]
status: lean
lean: TopologyByExample.KatetovExtension.anticompact_of_discrete
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.anticompact_of_discrete _ _ h
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of any
[discrete](../properties/discrete.md) space is
[anticompact](../properties/anticompact.md).

## Proof

Let $K$ be compact. It meets the
[closed discrete remainder](katetov-extension-remainder.md) in a
finite set $P$. If $K$ contains infinitely many original points,
partition them into infinitely many infinite parts. Each ultrafilter
in $P$ contains at most one part, so some part $B$ belongs to none
of them. Each added point of $K$ therefore has a neighbourhood
disjoint from $B$. As the original points are isolated, $B$ is
infinite, closed and discrete in $K$, a contradiction. $\blacksquare$
