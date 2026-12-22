---
name: Finitely many open sets and a torsion homeomorphism group force finiteness
kind: implication
hypotheses: [finitely-many-open-sets, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.FiniteOpens.finite_of_torsion
---
## Statement

A space with [finitely many open sets](../properties/finitely-many-open-sets.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

There are only finitely many ways to specify which open sets contain a
point. If the space were infinite, we could therefore choose distinct
points $x_n$, indexed by $n \in \mathbb Z$, all belonging to the same
open sets. Sending $x_n$ to $x_{n+1}$ and fixing all other points gives
a permutation preserving every open set. This homeomorphism has infinite
order, a contradiction. $\blacksquare$
