---
name: Hurewicz finite powers and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) if and only if $X$ does.

## Proof

The quotient map is a continuous surjection, so the property
[passes to the quotient](omega-hurewicz-continuous-images.md).
Every open set is a union of indistinguishability classes. Hence the
quotient map induces the original topology. Its range is the whole quotient,
so [the converse](omega-hurewicz-inducing-closed-range.md) also holds. $\blacksquare$
