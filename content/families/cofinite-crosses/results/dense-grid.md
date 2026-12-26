---
name: Dense subgrids
order: 4
status: lean
lean: TopologyByExample.CofiniteCross.dense
---
## Statement

If $E\subseteq A$ and $F\subseteq B$ are infinite, then $E\times F$
is dense in $G(A,B)$.

## Proof

A nonempty open set meets some column, hence meets all but finitely
many rows. Choose one of these rows with label in $F$. Its intersection
with the open set is cofinite, so includes a point with column label in
$E$. $\blacksquare$
