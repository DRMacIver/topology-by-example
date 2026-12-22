---
name: A compact subset of a finite support extension meets only finitely many vertices
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [compact]
status: lean
lean: TopologyByExample.FiniteSupportExtension.finite_vertices
---
## Statement

Every compact subset of the
[finite support extension](../operators/finite-support-extension.md)
$F(X)$ meets only finitely many vertices.

## Proof

For each finite $A\subseteq X$, take the open set consisting of $X$
and the vertices $v_B$ with $B\subseteq A$. These sets cover $F(X)$
and each contains only finitely many vertices. Finitely many suffice
to cover a given compact subset. $\blacksquare$
