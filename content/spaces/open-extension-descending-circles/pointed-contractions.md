---
value: true
status: lean
lean: TopologyByExample.DescendingCircles.pointed_openExtension
---
Write $X=D\cup\{q\}$ as in the [definition](index.md). Write
$f\leadsto g$ for continuous maps $X\to X$ if every open set
containing $g(y)$ contains $f(y)$ for each $y$. Keeping $f$ until
the last instant and then switching to $g$ gives a homotopy. Indeed,
the inverse image of an open set $U$ is
$$
([0,1)\times f^{-1}(U))\cup([0,1]\times g^{-1}(U)).
$$
This homotopy fixes every point fixed by both maps. Any continuous
map from an open subset of $D$ to $D$ extends continuously to $X$
by taking the value $q$ elsewhere, since every proper open set misses $q$.

*At $q$.* The only neighbourhood of $q$ is $X$, so
$\operatorname{id}_X\leadsto\operatorname{const}_q$.

*At $x\in D$ other than $p$.* In the
[order on $D$](../descending-circles/index.md), the principal upper
set of $x$ is open. Extend its constant map with value $x$ by $q$
elsewhere, obtaining $f$. Every open set containing $x$ contains
its upper set. Hence
$$
\operatorname{id}_X\leadsto f\quad\text{and}\quad
\operatorname{const}_x\leadsto f.
$$
Follow the first homotopy by the reverse of the second.

*At $p$.* On the open set $N_1=D\setminus\{r_0\}$ use the
[two maps contracting one tail inside the previous one](../descending-circles/lc.md).
They send $r_k$ to $r_{k-1}$ and $c_k$ respectively for $k\ge 1$,
fixing the remaining points of $N_1$. Extend them by $q$ to maps
$s,t$ on $X$. Extend the constant map at $p$ on $N_1$ in the same
way to obtain $k$. The inequalities $r_{i-1}\le r_i$,
$r_{i-1}\le c_i$ for $i\ge 1$ and $p\le t(y)$ for $y\in N_1$ give
$$
\operatorname{id}_X\leadsto s,\qquad
t\leadsto s,\qquad t\leadsto k,\qquad
\operatorname{const}_p\leadsto k.
$$
Off $N_1$ the right side of each relation is $q$. All maps fix $p$.
Concatenate these homotopies, reversing the second and fourth, to
contract $X$ to $p$ relative to $p$. $\blacksquare$
