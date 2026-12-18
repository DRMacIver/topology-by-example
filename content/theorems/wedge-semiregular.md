---
name: Semiregularity of closed-point wedges
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.semiregular, ~arg2.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.ClosedPointWedge.semiregular
lean_proof: >-
  fun hX hY h k ↦ by let := hX; let := hY; let := h; let := k;
  exact TopologyByExample.ClosedPointWedge.semiregular
---
## Statement

If $X$ and $Y$ are [semiregular](../properties/semiregular.md) and each
[has a closed point](../properties/has-closed-point.md), then their
[closed-point wedge sum](../operators/wedge.md) is semiregular.

## Proof

Identify the summands with their closed images in the wedge and write $g$
for their common point. Let $W$ be an open neighbourhood of $g$. Choose
regular open neighbourhoods $U$ and $V$ of $g$ in the respective summands
inside $W$. Their union is open in the wedge. Its closure meets the
summands in exactly the closures of $U$ and $V$, since both contain $g$.
The interior of this closure therefore meets the summands in subsets of
$U$ and $V$, so $U\cup V$ is regular open.

At a point of $X$ other than $g$, choose a regular open neighbourhood
in $X$ inside the given neighbourhood and avoiding $g$. It is open in
the wedge, and its closure lies in $X$. The interior of this closure
in the wedge is contained in its interior in $X$, so the neighbourhood
is regular open in the wedge as well. The same argument applies to $Y$.
$\blacksquare$
