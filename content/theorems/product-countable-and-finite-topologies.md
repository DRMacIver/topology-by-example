---
name: "Products with a finite topology"
kind: transfer
operator: product
clauses:
  - [~arg1.countably-many-open-sets, ~arg2.finitely-many-open-sets, result.countably-many-open-sets]
exchange: true
status: lean
lean: TopologyByExample.CountablyManyOpenSets.prod_finite
lean_proof: "fun _ h ↦ TopologyByExample.CountablyManyOpenSets.prod_finite h"
---
## Statement

If $X$ has [countably many open sets](../properties/countably-many-open-sets.md)
and $Y$ has [finitely many open sets](../properties/finitely-many-open-sets.md),
then $X\times Y$ has countably many open sets.
The same holds with the factors exchanged.

## Proof

For each open set $V$ of $Y$, take the largest open set $U_V$ of
$X$ such that $U_V\times V$ is contained in the given open set $W$.
It exists by taking a union. Every point of $W$ lies in a basic open
rectangle contained in $W$, so $W$ is the union of these finitely many
rectangles $U_V\times V$. There are only countably many choices of the
finite tuple $(U_V)_V$. $\blacksquare$
