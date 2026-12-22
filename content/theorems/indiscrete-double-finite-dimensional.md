---
name: "Indiscrete double preserves and reflects finite-dimensional"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: finite-dimensional
status: lean
lean: TopologyByExample.IndiscreteProd.finiteDimensionalSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ has the property [finite-dimensional](../properties/finite-dimensional.md)
if and only if $X$ does.

## Proof

The open sets of $X \times I_2$ are precisely the saturated sets $V \times I$ with $V \subseteq X$ open, so the covering dimensions of $X \times I_2$ and $X$ agree via the Kolmogorov quotient. $\blacksquare$
