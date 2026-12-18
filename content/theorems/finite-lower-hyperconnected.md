---
name: Hyperconnectedness of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
clauses:
  - [result.hyperconnected]
status: lean
lean: instance
---
## Statement

Every [finite lower Vietoris hyperspace](../operators/finite-lower.md)
is hyperconnected.

## Proof

Let $\mathcal U,\mathcal V$ be two nonempty open families, and choose
$A\in\mathcal U$ and $B\in\mathcal V$. Each condition of meeting a
specified open set is preserved on enlarging a finite set. Thus all open
families are upward closed and $A\cup B$ belongs to both. $\blacksquare$
