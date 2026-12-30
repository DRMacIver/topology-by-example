---
name: 'Meagre sets are exactly Lebesgue null sets'
order: 1
status: lean
lean: TopologyByExample.MeasureInterval.example_meagre_iff
---
## Statement

For $A\subseteq X$, meagreness in $X$, nowhere denseness in $X$
and Lebesgue outer measure zero are equivalent. Every such set
is closed and discrete in $X$.

## Proof

The interval has finite measure, so these are exactly the conclusions
of the [null set theorem for measure refinements](../../../theorems/measure-traces-null.md). $\blacksquare$
