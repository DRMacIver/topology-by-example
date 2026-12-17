---
name: "Continuum single-point indiscrete blow-up preserves and reflects Normal"
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.normalSpace_iff
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) $\operatorname{BlowUp}_1^{\mathfrak{c}}(X)$ has the property [Normal](../properties/normal.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{\mathfrak{c}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-normal.md). $\blacksquare$
