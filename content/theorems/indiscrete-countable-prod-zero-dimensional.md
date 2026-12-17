---
name: "Countable indiscrete product preserves and reflects Zero-dimensional"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: zero-dimensional
status: lean
lean: TopologyByExample.IndiscreteProd.zeroDimensionalSpace_iff
---
## Statement

The [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X \times I_{\aleph_0}$ has the property [Zero-dimensional](../properties/zero-dimensional.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\aleph_0}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-zero-dimensional.md). $\blacksquare$
