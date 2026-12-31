---
name: 'A countable network from a homotopy to a constant'
kind: general
concerns:
  properties: [monotonically-normal, countably-compact, countable-chain-condition, connected, second-countable, countable-network]
status: lean
lean: TopologyByExample.MonotoneContraction.range_network
---
## Statement

Suppose $Y$ is [countably compact](../properties/countably-compact.md)
and satisfies the
[countable chain condition](../properties/countable-chain-condition.md).
Let $I$ be [connected](../properties/connected.md) and
[second countable](../properties/second-countable.md), and let $X$ be
[monotonically normal](../properties/monotonically-normal.md). Suppose
$H:I\times Y\to X$ is continuous and $H_b$ is constant with value $q$
for some $b\in I$, where $H_t(z)=H(t,z)$. Then for every $a\in I$ the
range of $H_a$ has a [countable network](../properties/countable-network.md).

## Proof

Write $e=H_a$. Fix a monotone normality operator $m$ on $X$, a countable
base $\mathcal B$ and a countable dense set $T$ in $I$. By
[countable approximation](monotone-contraction-separable-images.md),
there is a countable $D\subseteq X$ whose closure contains the image
of $H$.

**The network.** For $J\in\mathcal B$, $t\in T$ and $u,v\in D$, take
the set of points $e(z)$ for which both of the following hold.

* Some $s\in J$ satisfies $H_s(z)=e(z)$.
* The points $u,v$ [test](monotone-contraction-pair-tests.md) the pair
  $e(z),H_t(z)$.

Add $\{q\}\cap e(Y)$ to these countably many sets. To show they form a
network, fix $e(x)\ne q$ and an open neighbourhood $U$ of $e(x)$ in
$X$. By regularity choose open $B$ with
$e(x)\in B\subseteq\overline B\subseteq U$.

**Choosing the times.** The closed set
$F=\{s:H_s(x)=e(x)\}$ contains $a$ and misses $b$, so it has a
boundary point $r\in F$. There is a $J\in\mathcal B$ containing $r$
such that for all $s,t\in J$ and all $z\in Y$,
$$
H_s(z)=e(z),\quad H_t(z)\in B\quad\Longrightarrow\quad e(z)\in U.
$$
Indeed, the set of triples $(s,t,z)$ with $H_s(z)=e(z)$,
$H_t(z)\in\overline B$ and $e(z)\notin U$ is closed. Its projection
to $I^2$ is closed, since $I^2$ is first countable and $Y$ is
countably compact. To see this, take a sequence in the projection
converging to a given point of its closure. Choose corresponding
$z_n$ and take a cluster point of this sequence in $Y$. Together
with the limit in $I^2$ it gives a cluster point of the triples,
which belongs to the closed set. The projection misses $(r,r)$, so
we can choose $J\times J$ disjoint from it.

Since $r$ is a boundary point of $F$ and $H_r(x)=e(x)$, there is
$t\in T\cap J$ outside $F$ with
$$
H_t(x)\in B\cap m(e(x),B).
$$
Indeed, the set of such times in $J\setminus F$ is open and nonempty.

**Choosing the tests.** Put $w=H_t(x)$ and take disjoint open
neighbourhoods $P,Q$ of $e(x),w$ respectively. Since both points lie
in $\overline D$, choose
$$
\begin{aligned}
u&\in D\cap m(e(x),B)\cap m(e(x),P),\\
v&\in D\cap m(w,B)\cap m(w,m(w,Q)).
\end{aligned}
$$
Then $e(x)$ belongs to the network member indexed by $J,t,u,v$,
using $r$ as the fixed time. For any $e(z)$ in that member, the
[pair of tests lemma](monotone-contraction-pair-tests.md) applied
to $e(x),w$ in $B$ gives $e(z)\in B$ or $H_t(z)\in B$. In the
latter case the fixed time for $z$ in $J$ gives $e(z)\in U$ by
our choice of $J$. Thus the member lies inside $U$. $\blacksquare$
