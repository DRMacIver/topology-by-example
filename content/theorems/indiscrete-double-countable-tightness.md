---
name: An indiscrete double has countable tightness iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.IndiscreteDouble.countablyTightSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has countable tightness](../properties/countable-tightness.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countable-tightness.md). $\blacksquare$
