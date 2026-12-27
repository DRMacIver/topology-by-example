---
name: 'Point-countable bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: point-countable-base
status: lean
lean: TopologyByExample.HasPointCountableBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[point-countable base](../properties/point-countable-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands.
A point belongs only to sets from its own summand, so it
belongs to at most countably many members of the resulting base. $\blacksquare$
