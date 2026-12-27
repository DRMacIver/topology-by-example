---
name: 'Weak extent for unions of continuous images'
kind: general
concerns:
  properties: [strongly-star-lindelof]
status: lean
lean: TopologyByExample.Cardinals.weakExtent_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The images cover $X$.

If each $Y_i$ has [weak extent](../properties/strongly-star-lindelof.md)
at most $\kappa$, then so does $X$. Thus for any open cover of
$X$ there is a set of at most $\kappa$ points with full star.

## Proof

Pull the given cover back along each $f_i$.

Choose a set $A_i$ of at most $\kappa$ points having full star in $Y_i$.
For $y\in Y_i$ some preimage contains $y$ and meets $A_i$.
The corresponding cover member contains $f_i(y)$ and meets
$f_i(A_i)$. Thus $\bigcup_i f_i(A_i)$ has full star
and has size at most $\kappa\cdot\kappa=\kappa$. $\blacksquare$
