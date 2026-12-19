---
name: Metacompactness of a cofinite row extension over a separable space
kind: transfer
operator: cofinite-row
clauses:
  - [~arg1.separable, ~arg1.metacompact, result.metacompact]
status: lean
lean: TopologyByExample.CofiniteRow.metacompact
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.CofiniteRow.metacompact"
---
## Statement

If $X$ is [separable](../properties/separable.md) and
[metacompact](../properties/metacompact.md), its
[cofinite row extension](../operators/cofinite-row.md) is metacompact.

## Proof

Restrict an open cover to $X$ and take a point-finite open refinement
there. Discard the empty set. The remaining family is countable since
each member contains a point of a fixed countable dense set, and each
such point lies in just finitely many members.

Give these sets distinct natural number indices. For each $V_n$ choose
an original cover member $U_n$ containing $V_n$. Add to $V_n$ those
row points $d_j\in U_n$ with $j\ge n$. This gives an open set since
$U_n$ contains a tail of the row. Include all row singletons as well.
The resulting open refinement is point-finite on $X$ by construction,
and $d_j$ belongs only to its singleton and possibly to enlarged sets
of index at most $j$. $\blacksquare$
