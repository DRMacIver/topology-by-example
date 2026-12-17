---
name: "Continuum indiscrete product preserves and reflects Fréchet–Urysohn"
kind: transfer
operator: indiscrete-continuum-prod
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.IndiscreteProd.frechetUrysohnSpace_iff
---
## Statement

The [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X \times I_{\mathfrak{c}}$ has the property [Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if $X$ does.

## Proof

The first-factor projection induces a homeomorphism $\operatorname{KQ}(X \times I_{\mathfrak{c}}) \cong \operatorname{KQ}(X)$, and the property transfers in both directions along the [Kolmogorov quotient](kolmogorov-quotient-frechet-urysohn.md). $\blacksquare$
