---
name: Bounded continuous functions on compact subsets of free groups
kind: general
concerns:
  operators: [free-topological-group, free-abelian-topological-group]
  properties: [compact]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.exists_bound_of_isCompact
---
## Statement

Let $G$ be the [free topological group](../operators/free-topological-group.md)
$F(X)$ or the [free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ on a space $X$. For each $g\in G$, extending a bounded continuous
real function $f$ to a homomorphism and evaluating it at $g$ gives a
bounded linear functional $T_g$ on the space $C_b(X)$ of such functions
with the supremum norm.

For each $r\ge 0$ the set $\{g:\lVert T_g\rVert\le r\}$ is closed in $G$.
The norms $\lVert T_g\rVert$ are bounded on every compact subset of $G$.

## Proof

Send each generator indexed by $x$ to evaluation at $x$. These evaluations
are linear functionals of norm at most one, so taking signed sums along a
word gives a bounded linear functional. The sum depends only on the
total exponent of each generator. In particular, on $F(X)$ it factors
through the continuous homomorphism to $A(X)$ taking each generator to
the corresponding generator.

For fixed $f$, the map $g\mapsto T_g(f)$ is the continuous homomorphism
extending $f$. Hence each inequality
$$
|T_g(f)|\le r\lVert f\rVert
$$
defines a closed set. Intersecting over $f$ proves the first claim.

If $K\subseteq G$ is compact, then $\{T_g(f):g\in K\}$ is bounded
for every $f$. Since $C_b(X)$ is a Banach space, the uniform boundedness
principle gives $\sup_{g\in K}\lVert T_g\rVert<\infty$ for nonempty
$K$. The empty case is immediate. $\blacksquare$
