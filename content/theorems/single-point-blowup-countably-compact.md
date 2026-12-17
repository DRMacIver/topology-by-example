---
name: A single-point indiscrete blow-up is countably compact iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: countably-compact
status: lean
lean: TopologyByExample.SinglePointBlowUp.countablyCompactSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is countably compact](../properties/countably-compact.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-countably-compact.md). $\blacksquare$
