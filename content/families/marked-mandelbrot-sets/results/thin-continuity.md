---
name: 'Continuity at every mark of empty interior'
status: lean
lean: TopologyByExample.continuousAt_markedCompacts_of_empty_interior
order: 19
when: [empty-interior]
---
## Statement

At any $z$ for which $M_z$ has empty interior, the two compact sets
$M_z$ and $\partial M_z$ vary continuously in the Hausdorff metric.

## Proof

Here $M_z=\partial M_z$. As in the [critical limit](critical-limit.md),
the marked sets are upper semicontinuous and their boundaries lower
semicontinuous. The boundary always lies in the marked set, so both
families converge to the same compact set as the mark approaches $z$. $\blacksquare$
