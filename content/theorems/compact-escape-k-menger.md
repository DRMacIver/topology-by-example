---
name: 'Escaping compact sets in a Hausdorff $k$-Menger space'
kind: general
concerns:
  properties: [t2, k-menger, compact, gdelta-points]
status: lean
lean: TopologyByExample.ParameterizedHL.escape_cover
---
## Statement

Let $X$ be a Hausdorff [$k$-Menger](../properties/k-menger.md) space
in which every point belongs to a compact
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md).
Suppose $f\colon\mathbb N\to X$ and $S\subseteq\mathbb N$ are such
that $f[S]$ lies in no compact set. Then there are an infinite
$T\subseteq S$ and an open cover $\mathcal W$ of $X$ such that
$\{n\in T:f(n)\in W\}$ is finite for each $W\in\mathcal W$.

## Proof

Call $D\subseteq\mathbb N$ *small* if $f[D]$ lies in some compact set,
and *positive* otherwise.
The small sets form an ideal containing the finite sets. The family
of sets $S\setminus D$ for small $D$ has the finite intersection
property. Extend it to an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$U$ on $\mathbb N$. Then $S\in U$ and no small set belongs to $U$.

Since $X$ is Hausdorff, at most one point $x$ has
$f^{-1}(O)\in U$ for every neighbourhood $O$ of $x$.
Take a compact $G_\delta$ set $K$ containing this point if it exists,
and $K=\emptyset$ otherwise. Each point outside $K$ belongs to an open
set $O$ with $f^{-1}(O)\notin U$. The space is
[$k$-Lindelöf](k-menger-implies-k-lindelof.md) and hence
[Lindelöf](k-lindelof-implies-lindelof.md). Its subspace $X\setminus K$
is a countable union of closed subspaces, so is Lindelöf as well.
Choose countably many such $O_i$ covering $X\setminus K$, repeating
sets if necessary. The complement is nonempty since $X$ is not compact.

Each $R_n=S\setminus\bigcup_{i\le n}f^{-1}(O_i)$ belongs to $U$ and
is therefore positive. Use [positive selection for compact traces](compact-traces-select-k-menger.md)
to choose $a_n\in R_n$ with positive range $D$.
For each $i$, only finitely many indices in $D$ map into $O_i$.

Some open neighbourhood $V$ of $K$ misses $f(n)$ for infinitely many
$n\in D$. Otherwise $K\cup f[D]$ would be compact. Indeed, finitely
many members of any open cover suffice for $K$, and their union would
leave only finitely many more points to cover. This contradicts positivity
of $D$. Take $T=D\setminus f^{-1}(V)$ and use $V$ together with the $O_i$. $\blacksquare$
