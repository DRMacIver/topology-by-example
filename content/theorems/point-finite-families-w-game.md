---
name: 'A point-finite family gives a winning neighbourhood strategy'
kind: general
concerns: {properties: [w-space]}
status: lean
lean: TopologyByExample.WeakProduct.Markers.strategy
---
## Statement

Suppose that at $p\in Y$ there is a point-finite family of open
sets with closures missing $p$ such that every neighbourhood of $p$
has complement covered by finitely many members of the family.
The neighbourhood player wins the
[$W$-game](../properties/w-space.md) at $p$.

## Proof

At each turn play the complement of the union of all members
containing any earlier reply. There are only finitely many such
members, and each has closure missing $p$, so this is a neighbourhood
of $p$. Each member contains at most one reply. Consequently only
finitely many replies can lie outside any given neighbourhood of
$p$, as required. $\blacksquare$
