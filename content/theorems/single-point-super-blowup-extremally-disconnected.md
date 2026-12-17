---
name: "Double-power-continuum single-point indiscrete blow-up preserves and reflects Extremally disconnected"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: extremally-disconnected
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.extremallyDisconnected_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ has the property [Extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-extremally-disconnected.md). $\blacksquare$
