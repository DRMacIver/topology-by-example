---
name: Local path connectedness of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [result.locally-path-connected]
status: lean
lean: instance
---
## Statement

Every [finite lower Vietoris hyperspace](../operators/finite-lower.md)
is locally path connected.

## Proof

Let $A,B$ belong to an open set $W$. Then $A\cup B$ belongs to $W$
and to every open neighbourhood of either endpoint. The path taking
the values $A$ at $0$, $B$ at $1$, and $A\cup B$ throughout $(0,1)$
is therefore continuous. Thus every nonempty open set is path connected.
$\blacksquare$
