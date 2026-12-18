---
name: A single-point indiscrete blow-up is of second category iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: second-category
status: lean
lean: TopologyByExample.SinglePointBlowUp.not_isMeagre_univ_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is of second category](../properties/second-category.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-second-category.md). $\blacksquare$
