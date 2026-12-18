---
name: A single-point indiscrete blow-up has a σ-locally finite base iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: sigma-locally-finite-base
status: lean
lean: TopologyByExample.SinglePointBlowUp.sigmaLocallyFiniteBase_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [has a σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sigma-locally-finite-base.md). $\blacksquare$
