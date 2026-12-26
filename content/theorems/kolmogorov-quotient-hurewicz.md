---
name: Hurewicz selection and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has [the Hurewicz property](../properties/hurewicz.md) if and only if $X$ does.

## Proof

The quotient map is a continuous surjection, so the property
[passes to the quotient](hurewicz-continuous-images.md).
Every open set is a union of indistinguishability classes. Hence the
quotient map induces the original topology. Its range is the whole quotient,
so [the converse](hurewicz-inducing-closed-range.md) also holds. $\blacksquare$
