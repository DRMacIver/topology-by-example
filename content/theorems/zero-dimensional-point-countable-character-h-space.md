---
name: Zero-dimensional spaces with a countable local base at one point are H-spaces
kind: general
concerns: {properties: [zero-dimensional, h-space, first-countable]}
status: lean
lean: TopologyByExample.Independence.countable_character_unit
---
## Statement

A [zero-dimensional](../properties/zero-dimensional.md) space in which
at least one point has a countable local base admits an
[H-space structure](../properties/h-space.md).

## Proof

Let $x$ have a countable local base. The quotient map to the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) is open and
continuous, so the image of this base is a local base at the image of $x$.
The quotient [is zero-dimensional](kolmogorov-quotient-zero-dimensional.md)
and $T_0$, hence $T_1$. There is therefore a sequence of clopen
neighbourhoods having only this point in common.

Use the [clopen sequence construction](nonempty-zero-dimensional-gdelta-points-implies-h-space.md)
with this point as unit. This gives an H-space structure on the
quotient and [hence on the original space](kolmogorov-quotient-h-space.md). $\blacksquare$
