---
value: false
status: lean
lean: TopologyByExample.FilteredTranslates.not_two
---
The set $D$ of natural numbers is [not closed](kc-space.md).
We show that it passes all compact Hausdorff domain tests.

First, a compact subset $K$ missing $0$ meets $D$ only finitely.
Otherwise split $K\cap D$ into two infinite parts. One part $E$ lies
outside $\mathcal U$. For any $B\subseteq E$, the set $B\cup\{0\}$
is closed in $X$. It is ordinarily closed, every nonintegral translate
sequence misses it, and its complement contains a member of
$\mathcal U$ since $D\setminus E\in\mathcal U$ and $\mathcal U$
is free. Intersecting with $K$ shows that every subset of $E$ is
closed in $K$. This would give an infinite closed discrete subspace
of a compact space.

Let $f:Z\to X$ be continuous, with $Z$ compact Hausdorff, and suppose
$f(z)\notin D$. By regularity choose a closed neighbourhood $C$ of
$z$ disjoint from the [closed](t1.md) set $f^{-1}(\{0\})$. Then
$f(C)$ is compact and meets $D$ only finitely. Removing the closed
inverse images of these finitely many points from $C$ gives a
neighbourhood of $z$ disjoint from $f^{-1}(D)$. Thus the latter
set is closed. $\blacksquare$
