---
name: Finiteness of the topology and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: finitely-many-open-sets
status: lean
lean: TopologyByExample.KolmogorovQuotient.finiteOpens_iff
---
## Statement

A space has [finitely many open sets](../properties/finitely-many-open-sets.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

The quotient map is onto, so distinct open sets have distinct inverse
images. Conversely, every open set of the original space is a union of
fibres, hence is the inverse image of its open image. This gives a
bijection between the two topologies. $\blacksquare$
