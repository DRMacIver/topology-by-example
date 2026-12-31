---
name: Spaces of countable spread with closed countable sets are hereditarily Lindelöf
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
countable subcover. For each $\alpha<\omega_1$, choose a point $x_\alpha$ of $Y$
outside the previously chosen sets, then a cover member $U_\alpha$ containing
$x_\alpha$. This is possible since only countably many sets have been chosen.

In the subspace of selected points, $U_\alpha$ misses all points chosen
after $x_\alpha$. The points chosen before $x_\alpha$ form a countable closed set,
so removing them leaves a neighbourhood isolating $x_\alpha$. This gives
an uncountable discrete subspace, contradicting countable spread. $\blacksquare$
