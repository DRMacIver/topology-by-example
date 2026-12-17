---
name: A single-point indiscrete blow-up is path connected iff the space is
kind: transfer
operator: single-point-blowup
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.SinglePointBlowUp.pathPreconnectedSpace_iff
---
## Statement

The [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [is path connected](../properties/path-connected.md) if and only if $X$ does.

## Proof

The canonical retraction induces a homeomorphism $\operatorname{KQ}(\operatorname{BlowUp}_1(X)) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-path-connected.md). $\blacksquare$
