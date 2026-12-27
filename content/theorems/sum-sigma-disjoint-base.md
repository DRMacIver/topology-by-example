---
name: 'σ-disjoint bases in sums'
kind: transfer
operator: sum
rule: iff-all
property: sigma-disjoint-base
status: lean
lean: TopologyByExample.HasSigmaDisjointBase.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[σ-disjoint base](../properties/sigma-disjoint-base.md) if and only if both
summands do.

## Proof

The summands inherit the property by
[restriction](subspace-basis-multiplicity.md). Conversely,
take the union of bases of the two open summands, pairing
the families with the same index.
A point belongs only to sets from its own summand, so it
belongs to at most one member of each combined family. $\blacksquare$
