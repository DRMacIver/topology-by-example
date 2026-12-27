---
name: 'Star-Lindelöfness with a σ-compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.star-lindelof, ~arg2.sigma-compact, result.star-lindelof]
exchange: true
status: lean
lean: TopologyByExample.StarCover.StarLindelof.prod_sigmaCompact
lean_proof: "by intro h hy; have := hy; exact TopologyByExample.StarCover.StarLindelof.prod_sigmaCompact (Y := Y) h"
---
## Statement

If $X$ is [star-Lindelöf](../properties/star-lindelof.md)
and $Y$ is [σ-compact](../properties/sigma-compact.md),
then $X\times Y$ is star-Lindelöf.
The same holds with the factors exchanged.

## Proof

Write $Y=\bigcup_n K_n$ with each $K_n$ compact. Given an open cover
of $X\times Y$, for each $n$ choose [a countable subfamily](family-star-covering-compact-section.md)
whose union has star containing $X\times K_n$. Combining the subfamilies
gives a countable family whose union has full star. $\blacksquare$
