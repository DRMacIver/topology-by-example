---
name: 'Star-compactness with a compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.star-compact, ~arg2.compact, result.star-compact]
exchange: true
status: lean
lean: TopologyByExample.StarCover.FamilyStar.prod_compact
lean_proof: "by intro h hy; have := hy; exact TopologyByExample.StarCover.FamilyStar.prod_compact (Y := Y) (b := .finite) h"
---
## Statement

If $X$ is [star-compact](../properties/star-compact.md)
and $Y$ is [compact](../properties/compact.md),
then $X\times Y$ is star-compact.
The same holds with the factors exchanged.

## Proof

Apply
[the compact section argument](family-star-covering-compact-section.md)
with $K=Y$. The star obtained covers the whole product. $\blacksquare$
