---
name: "Continuum single-point indiscrete blow-up preserves and reflects Zero-dimensional"
kind: transfer
operator: single-point-continuum-blowup
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.zeroDimensionalSpace_iff
---
## Statement

The [continuum single-point indiscrete blow-up](../operators/single-point-continuum-blowup.md) $\operatorname{BlowUp}_1^{\mathfrak{c}}(X)$ has the property [Zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{\mathfrak{c}}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-zero-dimensional.md). $\blacksquare$
