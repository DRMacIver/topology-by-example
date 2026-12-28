---
name: 'Selections on a common tail'
order: 11
status: lean
lean: TopologyByExample.MichaelScale.Scale.tail_selection
---
## Statement

Let $Y$ be [Hurewicz](../../../properties/hurewicz.md).
For each $n$ let $\mathcal U_n$ be a family of open sets in
$M_s\times Y$ covering $\mathrm{Fin}\times Y$. There are finite
$\mathcal V_n\subseteq\mathcal U_n$ and $\alpha<\mathfrak b$ such that
for every $\beta\geq\alpha$ and $y\in Y$ the point
$(\operatorname{ran}s_\beta,y)$ belongs to $\bigcup\mathcal V_n$
for all but finitely many $n$.

## Proof

Let $K_j$ be the compact subset of Cantor space consisting of sets
of size at most $j$. Fix $n,j,y$. Cover $K_j\times\{y\}$ by finitely
many rectangles inside members of $\mathcal U_n$, using ordinary
Cantor cylinders in the first coordinate. Their second coordinates
have a common open neighbourhood of $y$. Use one length $k$ for all
the cylinders. Every range with at most $j$ elements below $k$
agrees up to $k$ with a member of $K_j$, so the same finite selection
covers this range times that neighbourhood.

Apply the Hurewicz property in $Y$ to the resulting covers indexed
by pairs $(n,j)$. At each pair combine the finitely many selections
and take the largest required length $k(n,j)$, or zero for the
empty selection. Each $y$ is covered for all but finitely many
pairs.

Choose $\alpha$ such that $s_\alpha(j)>\max_{n\le j} k(n,j)$ for
infinitely many $j$. For each $n$ take one such $j\ge n$ and keep
the selection for $(n,j)$. For each $\beta\ge\alpha$ we eventually
have $s_\beta(j)\ge s_\alpha(j)$, giving the required bound on
the number of earlier elements. $\blacksquare$
