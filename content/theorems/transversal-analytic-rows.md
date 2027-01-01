---
name: 'Analytic codes turn full transversals on all thinnings into tails of every row'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, polish]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.of_analytic
---
## Statement

Let $x\in X$ and $f\colon\mathbb N\to X$. Put $D=f[\mathbb N]$.
The function may repeat values or omit $x$. Write $A\to x$ when
each neighbourhood of $x$ misses only finitely many points of $A$.
The *positive codes* $\mathcal C_{x,f}$ and *negative codes*
$\mathcal N_{x,f}$ are the following families of sets of indices.
$$
\begin{aligned}
 \mathcal C_{x,f}&=\{I\subseteq\mathbb N\mid f[I]\to x\},\\
 \mathcal N_{x,f}&=\{I\subseteq\mathbb N\mid f[I]\text{ misses some neighbourhood of }x\}.
\end{aligned}
$$
Suppose at least one is [analytic](../glossary/analytic-and-projective-sets.md)
in [Cantor space](../spaces/cantor-set/index.md) $2^{\mathbb N}$,
identifying sets of indices with their characteristic functions.

Let $(S_i)_{i\in\mathbb N}$ be pairwise disjoint countably infinite subsets of $D$
converging to $x$. If every [thinning](../properties/full-transversal-dichotomy.md)
admits a full transversal converging to $x$, then a single set
converging to $x$ contains all but finitely many points of every
$S_i$.

## Proof

*Parametrising the sets.* Write $\mathcal J$ for whichever family
is analytic. It contains the empty set. By analyticity there is a
continuous map from a [Polish space](../properties/polish.md) $P$
onto the characteristic functions of its members. Let $I_p$ be
the set coded at $p$ and put $B_p=f[I_p]$. For $z\in D$,
$$
 \{p\mid z\in B_p\}=\bigcup_{i\in f^{-1}(\{z\})}\{p\mid i\in I_p\}.
$$
Each set on the right is clopen, so membership in $B_p$ is open
as a condition on $p$. The space $P$ is
[second countable](separable-metrizable-implies-second-countable.md)
and [completely Baire](completely-metrizable-implies-completely-baire.md).

*Codes of converging sets.* If $\mathcal J=\mathcal C_{x,f}$,
each $B_p$ converges to $x$. Every converging $A\subseteq D$
occurs as a $B_p$, since $f[f^{-1}(A)]=A$. The
[theorem for families of converging sets](transversal-positive-tests.md)
gives the required set.

*Codes of sets missing a neighbourhood.* If
$\mathcal J=\mathcal N_{x,f}$, a converging $A\subseteq D$ meets
each $B_p$ finitely. Conversely, let $A\subseteq D$ meet each
$B_p$ finitely and take a neighbourhood $U$ of $x$. The set
$I=\{i\mid f(i)\notin U\}$ belongs to $\mathcal N_{x,f}$.
Thus $D\setminus U=f[I]=B_p$ for some $p$, so $A\setminus U$
is finite. We can therefore apply the
[theorem for finite intersection tests](transversal-negative-tests.md).
$\blacksquare$
