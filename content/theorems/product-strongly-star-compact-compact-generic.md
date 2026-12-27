---
name: 'Strong star-compactness with a compact factor having a generic point'
kind: transfer
operator: product
clauses:
  - [~arg1.strongly-star-compact, ~arg2.compact, ~arg2.has-generic-point, result.strongly-star-compact]
exchange: true
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.prod_generic
lean_proof: "by intro h hy hz; have := hy; have := hz; exact TopologyByExample.StarCover.StronglyStarCompact.prod_generic (Y := Y) h"
---
## Statement

If $X$ is [strongly star-compact](../properties/strongly-star-compact.md)
and $Y$ is [compact](../properties/compact.md) with a
[generic point](../properties/has-generic-point.md), then $X\times Y$
is strongly star-compact.
The same holds with the factors exchanged.

## Proof

Use the generic point as a one-point dense set in $Y$ and apply
[the compact section argument for points](point-star-covering-compact-section.md)
with $K=Y$. $\blacksquare$
