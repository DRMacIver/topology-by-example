---
name: 'Coding separations by an almost disjoint family'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.exists_traces
---
## Statement

Let $E$ be a subset of a separable
[Fréchet–Urysohn](../properties/frechet-urysohn.md) Hausdorff space
$X$. There is an almost disjoint family $(A_x)_{x\in E}$ of infinite
subsets of $\mathbb N$ such that whenever $S$ and $E\setminus S$
have disjoint open neighbourhoods in $X$, there is a
[partitioner](../families/psi-spaces/index.md) for $S\subseteq E$.

## Proof

Fix a countable dense set $D$ and an injection $e:D\to\mathbb N$.
For each $x\in E$ choose a sequence $u_x$ in $D$ converging to
$x$, using the Fréchet–Urysohn property. Identify $\mathbb N^2$
with $\mathbb N$ and put
$$
A_x=\{(n,e(u_x(n))):n\in\mathbb N\}.
$$
These sets are infinite by their first coordinates. If $x\ne y$,
the sequences $u_x,u_y$ are eventually in disjoint neighbourhoods.
Since equal pairs must have the same first coordinate, the two
traces intersect only finitely often.

If disjoint open sets $U,V$ contain $S,E\setminus S$ respectively,
take $Z=\mathbb N\times e[D\cap U]$. Convergence makes the traces
indexed by $S$ almost contained in $Z$, and all other traces almost
disjoint from $Z$. $\blacksquare$
