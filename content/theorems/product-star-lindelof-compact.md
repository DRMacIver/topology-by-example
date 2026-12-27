---
name: 'Star-Lindelöfness with a compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.star-lindelof, ~arg2.compact, result.star-lindelof]
exchange: true
status: lean
lean: TopologyByExample.StarCover.FamilyStar.prod_compact
lean_proof: "by intro h hy; have := hy; exact TopologyByExample.StarCover.FamilyStar.prod_compact (Y := Y) (b := .countable) h"
---
## Statement

If $X$ is [star-Lindelöf](../properties/star-lindelof.md)
and $Y$ is [compact](../properties/compact.md),
then $X\times Y$ is star-Lindelöf.
The same holds with the factors exchanged.

## Proof

Apply
[the compact section argument](family-star-covering-compact-section.md)
with $K=Y$. The star obtained covers the whole product. $\blacksquare$
