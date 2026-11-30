---
property: compact
value: true
when: [successor]
status: lean
lean: TopologyByExample.OrdinalSpace.compactSpace
---
If $\alpha = 0$, the space is empty, hence compact. Otherwise, since $\alpha$ is not a
limit ordinal, $\alpha = \beta + 1$ for an ordinal $\beta$, and the space is the closed
interval $[0, \beta]$ of its own order. The order is a well order, so every nonempty
subset has a greatest lower bound and every nonempty subset with an upper bound has a
least upper bound, by the theorem that
[every bounded subset of a well-ordered set has a least upper bound](../../../theorems/well-order-conditionally-complete.md).
So $[0, \beta]$ is compact, by the theorem that
[closed intervals of a conditionally complete linear order are compact](../../../theorems/conditionally-complete-order-compact-intervals.md).
$\blacksquare$
