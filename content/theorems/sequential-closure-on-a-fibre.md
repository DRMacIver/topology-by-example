---
name: 'Approaching a point of the closure along a single fibre'
kind: general
concerns:
  properties: [sequential, strongly-frechet-urysohn]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fibre
---
## Statement

Suppose $X$ is [sequential](../properties/sequential.md) and $Y$ is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Suppose also that for every $x$ in an open subset $U$ of $X$ there
are decreasing neighbourhoods $V_n$ of $x$ such that every sequence
$a_n\in V_n$ has a cluster point in $U$.

If $(x,y)\in\overline A$ for $A\subseteq X\times Y$, then $x$ lies
in the closure of
$$
 \{z\in X:(z,y)\text{ is the limit of a sequence in }A\}.
$$

## Proof

Fix $U$ and $V_n$ as above. The projections
$B_n=\pi_Y(A\cap(V_n\times Y))$ decrease, and $y\in\overline{B_n}$
for every $n$ by the product neighbourhoods at $(x,y)$.
Choose $b_n\in B_n$ tending to $y$ and lift each term to
$(a_n,b_n)\in A$ with $a_n\in V_n$.

Now $(a_n)$ has a cluster point in $U$. Since $X$ is
[pseudoradial](sequential-implies-pseudoradial.md), a
[subsequence converges](pseudoradial-cluster-subsequence.md) to some
$z\in U$. The corresponding pairs converge to $(z,y)$.
$\blacksquare$
