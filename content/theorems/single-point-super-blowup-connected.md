---
name: "Double-power-continuum single-point indiscrete blow-up preserves and reflects Connected"
kind: transfer
operator: single-point-super-blowup
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.preconnectedSpace_iff
---
## Statement

The [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md) $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ has the property [Connected](../properties/connected.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-connected.md). $\blacksquare$
