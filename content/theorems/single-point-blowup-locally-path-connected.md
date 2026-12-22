---
name: A single-point indiscrete blow-up is locally path connected iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: locally-path-connected
status: lean
lean: TopologyByExample.SinglePointBlowUp.locallyPathConnectedSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is locally path connected](../properties/locally-path-connected.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-locally-path-connected.md). $\blacksquare$
