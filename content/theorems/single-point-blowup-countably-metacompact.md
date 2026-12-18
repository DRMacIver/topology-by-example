---
name: A single-point indiscrete blow-up is countably metacompact iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.SinglePointBlowUp.countablyMetacompactSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is countably metacompact](../properties/countably-metacompact.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countably-metacompact.md). $\blacksquare$
