---
name: Quadratic growth gives density zero
status: lean
lean: TopologyByExample.DuncanSpace.density_zero_of_quadratic
---
## Statement

If $x_i\geq(i+1)^2$ for every $i$, then $x$ has asymptotic density zero.

## Proof

If $x_i<m$, then $(i+1)^2<m$, so $i<\lfloor\sqrt m\rfloor$.
Consequently $N(m,x)\leq\lfloor\sqrt m\rfloor$. For $m>0$,
$$0\leq\frac{N(m,x)}m\leq\frac1{\sqrt m},$$
and the upper bound tends to zero. $\blacksquare$
