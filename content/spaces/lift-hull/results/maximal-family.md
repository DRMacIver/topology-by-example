---
name: Existence of a maximal family of generators
order: 2
status: lean
lean: TopologyByExample.LiftHull.exists_maximal
---
## Statement

There exists an inclusion-maximal family satisfying the
[three conditions on generators](../index.md).

## Proof

First take all generators of the first kind. If $B$ has priority at
most that of $A$, the heights in $B$ are at most $t_A$.
[Descendants of $A$ lie higher](height.md), so $B$ misses $D(A)$.
This includes the case $B=A$. The other conditions are immediate.

Order all admissible families by inclusion. The union of a nonempty
chain is admissible. Each pair of generators occurs together in some
member of the chain, and the lower-level witnesses required by the
third condition remain available in the union. Zorn's lemma gives the
assertion. $\blacksquare$
