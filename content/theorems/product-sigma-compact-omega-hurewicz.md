---
name: Hurewicz finite powers and a σ-compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.omega-hurewicz, ~arg2.sigma-compact, result.omega-hurewicz]
exchange: true
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.prod_sigmaCompact
---
## Statement

If $X$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) and $Y$ is [σ-compact](../properties/sigma-compact.md),
then $X\times Y$ has the same property. The same holds with the factors exchanged.

## Proof

For finite $k$, rearrange the coordinates to identify $(X\times Y)^k$
with $X^k\times Y^k$. The second factor is [σ-compact](product-sigma-compact.md)
by induction, so [the product theorem](product-sigma-compact-hurewicz.md)
gives the Hurewicz property of this power. $\blacksquare$
