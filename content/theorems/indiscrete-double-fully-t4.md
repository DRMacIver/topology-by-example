---
name: An indiscrete double is fully T₄ iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: fully-t4
status: lean
lean: TopologyByExample.IndiscreteDouble.fullyT4Space_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is fully T₄](../properties/fully-t4.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-fully-t4.md). $\blacksquare$
