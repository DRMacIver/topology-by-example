---
name: 'Almost Lindelöf degree for unions of continuous images'
kind: general
concerns:
  properties: [almost-lindelof]
status: lean
lean: TopologyByExample.Cardinals.almostLindelofDegree_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The images cover $X$.

If each $Y_i$ has [almost Lindelöf](../properties/almost-lindelof.md)
degree at most $\kappa$, then so does $X$. Thus every open cover
of $X$ has a subfamily of size at most $\kappa$ whose members have
closures covering $X$.

## Proof

Pull the given cover back along each $f_i$.

Choose at most $\kappa$ members whose closures cover $Y_i$, and for
each take a corresponding original set. Their closures cover
$f_i(Y_i)$, since a continuous map sends the closure of a preimage
into the closure of the original set. Combine these selections
to obtain at most $\kappa\cdot\kappa=\kappa$ members. $\blacksquare$
