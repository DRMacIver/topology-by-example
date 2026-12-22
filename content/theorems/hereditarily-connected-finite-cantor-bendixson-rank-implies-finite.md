---
name: Hereditarily connected spaces of finite Cantor–Bendixson rank are finite
kind: implication
hypotheses: [hereditarily-connected, finite-cantor-bendixson-rank]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_hereditarilyConnected_finiteCantorBendixsonRank
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) space of [finite
Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) is
[finite](../properties/finite.md).

## Proof

Let $S$ be a subset of the space, and let $x$ and $y$ be distinct points of $S$. One of them
lies in the closure of the other, so it is not isolated in $S$. Hence $S$ has at most one
isolated point. Each passage to the derived set therefore removes at most one point. If the
space becomes empty after $n$ steps, it has at most $n$ points. $\blacksquare$
