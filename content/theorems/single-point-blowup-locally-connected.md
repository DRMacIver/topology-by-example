---
name: A single-point indiscrete blow-up is locally connected iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyConnectedSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is locally connected](../properties/locally-connected.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-connected.md). $\blacksquare$
