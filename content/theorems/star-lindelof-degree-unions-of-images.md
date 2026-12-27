---
name: 'Star-Lindelöf degree for unions of continuous images'
kind: general
concerns:
  properties: [star-lindelof]
status: lean
lean: TopologyByExample.Cardinals.starLindelofDegree_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The images cover $X$.

If each $Y_i$ has [star-Lindelöf](../properties/star-lindelof.md)
degree at most $\kappa$, then so does $X$. Thus for any open cover
of $X$ there is a subfamily of size at most $\kappa$ whose union
has full star.

## Proof

Pull the given cover back along each $f_i$.

Choose at most $\kappa$ members whose union has full star in $Y_i$.
Retain one original set for each selected preimage.
For $y\in Y_i$ a cover member through $f_i(y)$ meets one of
the retained sets, since their preimages already meet.
The combined selection therefore suffices and has size at most
$\kappa\cdot\kappa=\kappa$. $\blacksquare$
