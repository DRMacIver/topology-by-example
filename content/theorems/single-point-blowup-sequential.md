---
name: A single-point indiscrete blow-up is sequential iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.SinglePointBlowUp.sequentialSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is sequential](../properties/sequential.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-sequential.md). $\blacksquare$
