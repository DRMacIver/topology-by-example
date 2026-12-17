---
name: A single-point indiscrete blow-up is fully T₄ iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: fully-t4
status: lean
lean: TopologyByExample.SinglePointBlowUp.fullyT4Space_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is fully T₄](../properties/fully-t4.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-fully-t4.md). $\blacksquare$
