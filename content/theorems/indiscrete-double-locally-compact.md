---
name: An indiscrete double is locally compact iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.IndiscreteDouble.locallyCompactSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is locally compact](../properties/locally-compact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-compact.md). $\blacksquare$
