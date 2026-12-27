---
name: 'A continuous choice of Julia fixed point'
status: lean
lean: TopologyByExample.exists_continuous_rightFixedPoint
order: 14
---
## Statement

There is a continuous $s:M\to\mathbb C$ with $s(c)\in J_c$,
$f_c(s(c))=s(c)$ and $\operatorname{Re}s(c)\ge1/2$, where $J_c$
is the [Julia set](../../../families/quadratic-julia-sets/index.md).

## Proof

The roots of $z^2-z+c=0$ add to $1$. A root $1/2+iy$ gives
$c=1/4+y^2$, so by the [real trace](real-trace.md) this is possible
only at $c=1/4$ with $y=0$. There is exactly one root in
$\operatorname{Re}z\ge1/2$, counting the double root once. The roots
over $M$ are bounded because $c=z-z^2$ stays bounded.
Thus the graph of this choice is compact, being closed and bounded,
and its projection to $M$ is a continuous bijection. Its inverse is continuous.

Away from $1/4$ the root is repelling since $|2z|>1$ and hence belongs
to $J_c$. At $1/4$ the fixed point $1/2$ belongs to the filled set but
every real point to its right [escapes](../../../families/filled-quadratic-julia-sets/results/cusp.md),
so it too lies on the boundary. $\blacksquare$
