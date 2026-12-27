---
name: 'Weak Lindelöf degree for unions of continuous images'
kind: general
concerns:
  properties: [weakly-lindelof]
status: lean
lean: TopologyByExample.Cardinals.weakLindelofDegree_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The union of the images is dense in $X$.

If each $Y_i$ has [weak Lindelöf](../properties/weakly-lindelof.md)
degree at most $\kappa$, then so does $X$. Thus every open cover
of $X$ has a subfamily of size at most $\kappa$ with dense union.

## Proof

Pull the given cover back along each $f_i$.

Choose at most $\kappa$ members with dense union in $Y_i$, and for
each keep one corresponding original set. The closure of the union
of the original sets contains $f_i(Y_i)$ by continuity.
The combined selection has size at most $\kappa\cdot\kappa=\kappa$,
and the closure of its union contains a dense subset of $X$. $\blacksquare$
