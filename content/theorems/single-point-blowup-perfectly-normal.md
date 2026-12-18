---
name: A single-point indiscrete blow-up is perfectly normal iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: perfectly-normal
status: lean
lean: TopologyByExample.SinglePointBlowUp.perfectlyNormalSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is perfectly normal](../properties/perfectly-normal.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-perfectly-normal.md). $\blacksquare$
