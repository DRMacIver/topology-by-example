---
name: Closed-point wedges preserve subparacompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.subparacompact, ~arg2.subparacompact, result.subparacompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.subparacompact
lean_proof: "fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.subparacompact h1 h2"
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If both are [subparacompact](../properties/subparacompact.md),
then so is their [wedge](../operators/wedge.md).

## Proof

Given an open cover of the wedge, keep one member $U$ containing the
common point $p$ and delete $p$ from the other members. The resulting sets
are open since $p$ is closed. Restrict to each summand and take a sequence
of open refining covers witnessing subparacompactness on that side.

At each index combine the two covers by merging all members containing
$p$ into one. Their union is contained in $U$ and open by the quotient
topology. Members missing $p$ remain open in the wedge. The common point
belongs to a unique member at every index. Each other point belongs to a
unique member at any index where this was true in its own summand, since
merging cannot increase the number of sets containing it. $\blacksquare$
