---
name: 'Collapsing two sequence limits with a common second coordinate'
kind: general
concerns:
  properties: [alpha-3, strongly-frechet-urysohn]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.collapse
---
## Statement

Suppose $X$ is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
and $Y$ has [$\alpha_3$](../properties/alpha-3.md).
Let $x_i\to x$ in $X$ and fix $y\in Y$. If each $(x_i,y)$ is the
limit of a sequence in $A\subseteq X\times Y$, then so is $(x,y)$.

## Proof

Take $(u_{ij},v_{ij})\in A$ tending to $(x_i,y)$ as $j\to\infty$.
[Thin the rows](alpha-3-counting-repetitions.md) using the second
coordinates. Write $B$ for the retained positions and put
$$
 D_n=\{u_{ij}:(i,j)\in B,\ i\ge n\}.
$$
These sets decrease. To see that $x\in\overline{D_n}$, take an
open neighbourhood $U$ of $x$. Choose $i\ge n$ with $x_i\in U$
and infinitely many positions retained in row $i$. Some retained
term in that row has $u_{ij}\in U$.

Strong selection gives $u_{i_n j_n}\in D_n$ tending to $x$, with
$(i_n,j_n)\in B$ and $i_n\ge n$. These positions eventually avoid
every finite set, so $v_{i_n j_n}\to y$ by the thinning property.
The corresponding pairs converge to $(x,y)$. $\blacksquare$
