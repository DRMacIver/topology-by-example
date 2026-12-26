---
name: The δ property and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: delta-space
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has [the Gerlits–Nagy δ property](../properties/delta-space.md) if and only if $X$ does.

## Proof

The quotient map is a continuous surjection, so the property
[passes to the quotient](gerlits-nagy-delta-image.md).
Every open set is a union of indistinguishability classes. Hence the
quotient map induces the original topology. Its range is the whole quotient,
so [the converse](delta-space-inducing-closed-range.md) also holds. $\blacksquare$
