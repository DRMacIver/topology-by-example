---
name: "Power-continuum single-point indiscrete blow-up preserves and reflects Path connected"
kind: transfer
operator: single-point-power-blowup
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.pathPreconnectedSpace_iff
---
## Statement

The [power-continuum single-point indiscrete blow-up](../operators/single-point-power-blowup.md) $\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)$ has the property [Path connected](../properties/path-connected.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-path-connected.md). $\blacksquare$
