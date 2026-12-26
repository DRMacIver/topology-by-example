---
name: 'Separation using countably many boundary lines'
order: 15
status: lean
lean: TopologyByExample.Pruefer.separated_of_centres
---
## Statement

Let $F,K$ be disjoint closed subsets of $P_A$. If
$$
S=\{a\in A:F\cap L_a\ne\varnothing\}
$$
is countable and relatively $G_\delta$ in $A$, then $F$ and $K$ have
disjoint open neighbourhoods.

## Proof

Let $Y=H\cup\bigcup_{a\in S}L_a$. This is an open
[metrizable](metrizability.md) subspace containing $F$, since it is
the surface with set of centres $S$. Take disjoint open neighbourhoods
$V,W$ in $Y$ of $F,K\cap Y$ respectively. They are open in $P_A$.

Since $S$ is countable, $A\setminus S$ is relatively $G_\delta$ too.
Choose [disjoint open neighbourhoods](separating-lines.md) $U,U'$ of
the lines over $S$ and over $A\setminus S$ respectively. The
[expansion](expansion.md) $B=B(F)$ contains $F\cap H$, and is open
by its defining strict inequalities. Its closure meets the boundary
only in $F$ and so misses $K\setminus Y$.
Thus
$$
V\cap(U\cup B),\qquad W\cup(U'\setminus\overline B)
$$
are disjoint open neighbourhoods of $F$ and $K$. $\blacksquare$
