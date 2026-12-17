---
name: A single-point indiscrete blow-up is coherent iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.SinglePointBlowUp.coherentSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is coherent](../properties/coherent.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-coherent.md). $\blacksquare$
