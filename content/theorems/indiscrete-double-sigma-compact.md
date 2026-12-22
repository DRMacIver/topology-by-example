---
name: An indiscrete double is σ-compact iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.IndiscreteDouble.sigmaCompactSpace_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [is σ-compact](../properties/sigma-compact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sigma-compact.md). $\blacksquare$
