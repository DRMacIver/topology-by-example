---
name: "Countable indiscrete product preserves and reflects Metacompact"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.IndiscreteProd.metacompactSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Metacompact](../properties/metacompact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-metacompact.md). $\blacksquare$
