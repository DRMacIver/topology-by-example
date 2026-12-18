---
name: "Countable indiscrete product preserves and reflects Lindelöf"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.IndiscreteProd.lindelofSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Lindelöf](../properties/lindelof.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-lindelof.md). $\blacksquare$
