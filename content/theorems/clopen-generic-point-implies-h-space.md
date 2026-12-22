---
name: A homotopy unit from a generic point of a clopen subspace
kind: general
concerns:
  properties: [has-generic-point, h-space]
status: lean
lean: TopologyByExample.admitsHSpace_of_clopen_genericPoint
---
## Statement

If a clopen subspace $P$ of $X$ has a
[generic point](../properties/has-generic-point.md), then $X$ admits
an [H-space structure](../properties/h-space.md).

## Proof

Let $e$ be generic in $P$. Define
$$
\mu(x,y)=
\begin{cases}
y & x\in P,\\
x & x\notin P.
\end{cases}
$$
This map is continuous on two complementary clopen sets. Left
translation by $e$ is the identity. Right translation collapses $P$
to $e$ and fixes its complement.

Use right translation at all times $t<1$ and the identity at $t=1$.
On $P$, continuity at time $1$ follows because every nonempty relatively
open set contains $e$. Outside $P$ the homotopy is stationary, and it
also fixes $e$. $\blacksquare$
