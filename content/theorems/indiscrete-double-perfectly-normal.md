---
name: An indiscrete double is perfectly normal iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.IndiscreteDouble.perfectlyNormalSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is perfectly normal](../properties/perfectly-normal.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-perfectly-normal.md). $\blacksquare$
