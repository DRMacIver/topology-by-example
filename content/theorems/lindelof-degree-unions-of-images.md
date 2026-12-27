---
name: 'Lindelöf degree for unions of continuous images'
kind: general
concerns:
  properties: [lindelof]
status: lean
lean: TopologyByExample.Cardinals.lindelofDegree_le_of_ranges
---
## Statement

Let $\kappa$ be an infinite cardinal. Suppose
$f_i:Y_i\to X$ for $i\in I$ are continuous maps and $|I|\leq\kappa$.
The images cover $X$.

If each $Y_i$ has [Lindelöf](../properties/lindelof.md) degree
at most $\kappa$, then so does $X$. Thus every open cover of $X$
has a subcover of size at most $\kappa$.

## Proof

Pull the given cover back along each $f_i$.

Select at most $\kappa$ members covering $Y_i$, and for each select
one corresponding original set. These sets cover $f_i(Y_i)$.
Together the selections cover $X$ and their total size is at most
$\kappa\cdot\kappa=\kappa$. $\blacksquare$
