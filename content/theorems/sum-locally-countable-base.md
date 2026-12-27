---
name: 'Locally countable bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: locally-countable-base
status: lean
lean: TopologyByExample.HasLocallyCountableBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[locally countable base](../properties/locally-countable-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands.
At a point use the witnessing neighbourhood inside its own
summand. It is a neighbourhood in the sum and meets no set
from the opposite summand. $\blacksquare$
