---
name: 'Failure of analyticity'
order: 9
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.not_analytic
---
## Statement

A Bernstein set $X$ in a nonempty Polish space without isolated points
is not *analytic*, that is, it is not the continuous image of a Polish space.

## Proof

Every [Polish space is K-analytic](../../../theorems/polish-implies-k-analytic.md)
and [continuous images preserve K-analyticity](../../../theorems/k-analytic-continuous-images.md).
The [compact image obstruction](../values/k-analytic.md) applies in this
ambient space as well. $\blacksquare$
