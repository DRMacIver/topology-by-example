---
name: A single-point indiscrete blow-up is σ-compact iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.SinglePointBlowUp.sigmaCompactSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is σ-compact](../properties/sigma-compact.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sigma-compact.md). $\blacksquare$
