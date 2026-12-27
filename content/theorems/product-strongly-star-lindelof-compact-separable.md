---
name: 'Strong star-Lindelöfness with a separable compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.strongly-star-lindelof, ~arg2.compact, ~arg2.separable, result.strongly-star-lindelof]
exchange: true
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.prod_compact
lean_proof: "by intro h hy hz; have := hy; have := hz; exact TopologyByExample.StarCover.StronglyStarLindelof.prod_compact (Y := Y) h"
---
## Statement

If $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
and $Y$ is [separable](../properties/separable.md) and [compact](../properties/compact.md),
then $X\times Y$ is strongly star-Lindelöf.
The same holds with the factors exchanged.

## Proof

Take a countable dense set in $Y$ and apply
[the compact section argument](point-star-covering-compact-section.md)
with $K=Y$. The star obtained covers the whole product. $\blacksquare$
