---
name: An indiscrete double has a σ-locally finite base iff the space is
kind: transfer
operator: indiscrete-double
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.IndiscreteDouble.sigmaLocallyFiniteBase_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ [has a σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_2) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sigma-locally-finite-base.md). $\blacksquare$
