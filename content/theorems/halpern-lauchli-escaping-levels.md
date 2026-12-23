---
name: 'Homogeneous levels escaping every compact set'
kind: general
concerns:
  spaces: [cantor-set]
  properties: [k-menger, t2, gdelta-points]
status: lean
lean: TopologyByExample.ParameterizedHL.escaping_levels
---
## Statement

Let $X$ be a Hausdorff [$k$-Menger](../properties/k-menger.md)
space in which every point belongs to a compact
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md).
Let $f\colon\mathbb N\to X$ and suppose $f[S]$ is contained in
no compact set, where $S\subseteq\mathbb N$.

For every finite colouring $g(k,t,u)$ as in
[parametrised Halpern–Läuchli](parametrised-halpern-lauchli.md)
there are an infinite $A\subseteq S$, a colour $e$ and nonempty
perfect sets $P_j\subseteq 2^{\mathbb N}$ for $j<d$ such that
$\{n\in A:f(n)\in K\}$ is finite for every compact $K\subseteq X$,
and every infinite $B\subseteq A$ has infinitely many $k\in B$ with
$$
g(k,B\cap[0,k),u)=e\quad\text{for all }
u\in\prod_{j<d}(P_j\mathbin{\upharpoonright}k).
$$

## Proof

The [compact escape theorem](compact-escape-k-menger.md) gives an
infinite $T\subseteq S$ and an open cover of $X$ with each member
containing $f(n)$ for only finitely many $n\in T$. Each compact
set is covered by finitely many members and so has the same property.
Use the [positive level theorem](halpern-lauchli-positive-levels.md)
inside $T$ with the ideal of finite sets, which admits
[infinite diagonals](parametrised-halpern-lauchli.md).
The resulting $A\subseteq T$ retains the compact escape property. $\blacksquare$
