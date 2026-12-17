---
name: An indiscrete double is of second category iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: second-category
status: lean
lean: TopologyByExample.IndiscreteDouble.not_isMeagre_univ_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is of second category](../properties/second-category.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-second-category.md). $\blacksquare$
