---
name: "Power-continuum single-point indiscrete blow-up preserves and reflects Locally path connected"
kind: transfer
operator: single-point-power-blowup
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.locallyPathConnectedSpace_iff
---
## Statement

The [power-continuum single-point indiscrete blow-up](../operators/single-point-power-blowup.md) $\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)$ has the property [Locally path connected](../properties/locally-path-connected.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-path-connected.md). $\blacksquare$
