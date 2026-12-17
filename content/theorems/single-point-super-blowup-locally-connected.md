---
name: "Double-power-continuum single-point indiscrete blow-up preserves and reflects Locally connected"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.locallyConnectedSpace_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ has the property [Locally connected](../properties/locally-connected.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-connected.md). $\blacksquare$
