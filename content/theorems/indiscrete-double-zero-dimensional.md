---
name: An indiscrete double is zero-dimensional iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.IndiscreteDouble.zeroDimensionalSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-zero-dimensional.md). $\blacksquare$
