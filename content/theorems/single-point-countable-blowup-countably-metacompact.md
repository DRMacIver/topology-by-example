---
name: "Countable single-point indiscrete blow-up preserves and reflects Countably metacompact"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.countablyMetacompactSpace_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ has the property [Countably metacompact](../properties/countably-metacompact.md) if and only if $X$ does.

## Proof

The retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1^{\aleph_0}(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countably-metacompact.md). $\blacksquare$
