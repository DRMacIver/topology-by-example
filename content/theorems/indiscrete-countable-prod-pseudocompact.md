---
name: "Countable indiscrete product preserves and reflects Pseudocompact"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: pseudocompact
status: lean
lean: TopologyByExample.IndiscreteProd.pseudocompactSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Pseudocompact](../properties/pseudocompact.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-pseudocompact.md). $\blacksquare$
