---
name: 'Strong star-Lindelöfness with a separable σ-compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.strongly-star-lindelof, ~arg2.sigma-compact, ~arg2.separable, result.strongly-star-lindelof]
exchange: true
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.prod_sigmaCompact
lean_proof: "by intro h hy hz; have := hy; have := hz; exact TopologyByExample.StarCover.StronglyStarLindelof.prod_sigmaCompact (Y := Y) h"
---
## Statement

If $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
and $Y$ is [separable](../properties/separable.md) and [σ-compact](../properties/sigma-compact.md),
then $X\times Y$ is strongly star-Lindelöf.
The same holds with the factors exchanged.

## Proof

Write $Y=\bigcup_n K_n$ with each $K_n$ compact. Given an open cover
of $X\times Y$, use a countable dense set in $Y$ to [obtain
countably many points](point-star-covering-compact-section.md) whose
star contains $X\times K_n$ for each $n$. The union of these point
sets is countable and its star covers the product. $\blacksquare$
