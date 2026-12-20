---
name: Closed-point wedges preserve strong paracompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.strongly-paracompact, ~arg2.strongly-paracompact, result.strongly-paracompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.stronglyParacompact
lean_proof: "fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.stronglyParacompact h1 h2"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If both are [strongly paracompact](../properties/strongly-paracompact.md),
then so is their [wedge](../operators/wedge.md).

## Proof

Given an open cover of the wedge, choose a member $U$ containing the
common point $p$. Delete $p$ from every other member. The resulting sets
are open since $p$ is closed. Restrict this cover to each summand and take
a star-finite open refinement on each side.

Merge all refining sets containing $p$ into a single set $V$. This is open
by the quotient topology and contained in $U$. All remaining sets are
open in the wedge because they avoid $p$. On each side only finitely many
sets were merged, since they all met one another. Thus $V$ meets only
finitely many remaining sets. Each remaining set meets only finitely many
others on its own side and none across the join, apart from the possible
intersection with $V$. This gives a star-finite open refinement.
$\blacksquare$
