---
name: Hereditary Lindelöfness from countable spread and closed countable sets
kind: implication
hypotheses: [countable-sets-closed, countable-spread]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.CountableSetsClosed.hereditarilyLindelof_of_countableSpread
---
## Statement

A space of [countable spread](../properties/countable-spread.md) in which
[every countable set is closed](../properties/countable-sets-closed.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Suppose a subspace $Y$ has a cover by relatively open sets with no
countable subcover. For each $α<ω_1$, choose a point $x_α$ of $Y$
outside the previously chosen sets, then a cover member $U_α$ containing
$x_α$. This is possible since only countably many sets have been chosen.

In the subspace of selected points, $U_α$ misses all points chosen
after $x_α$. The points chosen before $x_α$ form a countable closed set,
so removing them leaves a neighbourhood isolating $x_α$. This gives
an uncountable discrete subspace, contradicting countable spread. $\blacksquare$
