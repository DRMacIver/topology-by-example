---
name: 'Neither factor is Hurewicz'
order: 7
status: lean
lean: TopologyByExample.MichaelScale.Pair.not_hurewicz
---
## Statement

Neither $M_0$ nor $M_1$ has the [Hurewicz property](../../../properties/hurewicz.md).

## Proof

Each factor is Lindelöf by [finite-power selection](obstruction.md).
A Lindelöf modification of this form
[has a Menger product with every Hurewicz space](../../michael-scale-powers/results/partner.md).
Thus either factor being Hurewicz would contradict the failure of
[Lindelöfness of their product](mixed.md). $\blacksquare$
