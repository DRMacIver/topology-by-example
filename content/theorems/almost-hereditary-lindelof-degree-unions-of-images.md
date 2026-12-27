---
name: 'Almost hereditary Lindelöf degree for unions of continuous images'
kind: general
concerns:
  properties: [almost-hereditarily-lindelof]
status: lean
lean: TopologyByExample.Cardinals.almostHereditaryLindelof_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The images cover $X$.

If each $Y_i$ has [almost hereditary Lindelöf](../properties/almost-hereditarily-lindelof.md)
degree at most $\kappa$, then so does $X$. Thus every family of open
sets of $X$ has a subfamily of size at most $\kappa$ whose members
have closures covering the union of the family.

## Proof

Pull the given family back along each $f_i$.

Choose at most $\kappa$ members whose closures cover the union
of the inverse images in $Y_i$. For each retained member take a
corresponding original set. By continuity their closures in $X$
cover the part of the original union in $f_i(Y_i)$. Taking all
these selections requires at most $\kappa\cdot\kappa=\kappa$ members. $\blacksquare$
