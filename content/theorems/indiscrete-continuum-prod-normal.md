---
name: "Continuum indiscrete product preserves and reflects Normal"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.IndiscreteProd.normalSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [Normal](../properties/normal.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\mathfrak{c}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-normal.md). $\blacksquare$
