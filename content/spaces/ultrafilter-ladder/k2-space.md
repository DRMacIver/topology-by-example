---
value: false
status: lean
lean: TopologyByExample.CoveredLadder.not_two
---
The set $H=D\cup P$ of [ladder terms and their two prescribed
limits](index.md) is countable. It meets every nonempty open set,
so is not closed in the uncountable space.

We first show that every compact set $K$ missing $P$ meets $D$
only finitely. Otherwise split the infinite set $L^{-1}(K)$ into two
infinite parts. One part $T$ lies outside $\mathcal U$, so
$\mathbb N\setminus T\in\mathcal U$. Put $E=L(T)$.

For each $B\subseteq E$, the set $B\cup P$ is closed in the original
topology. Indeed it contains both prescribed limits at $a$, and any
ladder with a different supremum meets $D$ in only finitely many terms.
It remains closed here since the indices of its complement include
$\mathbb N\setminus T$ except for at most two terms. Intersecting
with $K$ shows that every subset of $E$ is closed in $K$. This
would give an infinite closed discrete subspace of the compact
space $K$, a contradiction.

Now let $f:Z\to X$ be continuous with $Z$ compact Hausdorff, and take
$z\notin f^{-1}(H)$. Since $P$ is [closed](t1.md), regularity gives
a closed neighbourhood $C$ of $z$ missing $f^{-1}(P)$. The compact
set $f(C)$ meets $H$ in only finitely many points. Removing their
closed inverse images from $C$ leaves a neighbourhood of $z$ missing
$f^{-1}(H)$. Thus $f^{-1}(H)$ is closed for every such map.
$\blacksquare$
