---
name: Bounded selections from groupable ω-subcovers
kind: general
concerns:
  properties: [omega-choose-groupable, omega-menger]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.boundedCovers
---
## Statement

Let $X$ be an [ω-Menger](../properties/omega-menger.md) space with the
[groupable ω-subcover property](../properties/omega-choose-groupable.md). For each $m\in\mathbb N$ let
$(U_{m,i})_{i\in\mathbb N}$ be an open cover of $X$. Then there is $b\colon\mathbb N\to\mathbb N$ such that for each
$x\in X$ and all sufficiently large $m$ we have $x\in U_{m,i}$ for some $i\le b(m)$.

## Proof

Put $V_{m,i}=\bigcup_{j\le i}U_{m,j}$. If each $m$ has some $i$ with $V_{m,i}=X$, let $b(m)$ be such an $i$. Otherwise fix
$m_0$ with $V_{m_0,i}\ne X$ for all $i$, and put
$$
W_{m,i}=\bigcap_{l\le m_0+m}V_{l,i}.
$$
These sets are open, proper and increasing in $i$. For fixed $m$ each finite subset of $X$ lies in $W_{m,i}$ for all
sufficiently large $i$. So $\{W_{m,i}:i\in\mathbb N\}$ is an $\omega$-cover.

*One set per cover.* The $\omega$-Menger property gives finite subfamilies of these $\omega$-covers whose union is an
$\omega$-cover. Let $k(m)$ bound the indices of the sets chosen from the $m$th one, and put $w_m=W_{m,k(m)}$. Then
$\{w_m:m\in\mathbb N\}$ is an $\omega$-cover.

*Late blocks.* Take a groupable $\omega$-subcover with blocks $\mathcal B_0,\mathcal B_1,\dots$, and for each of its
members $u$ choose $e(u)$ with $w_{e(u)}=u$. The blocks are disjoint, so for each $m$ only finitely many of them contain
one of $w_0,\dots,w_{m-1}$. Hence there is $n(m)\ge m$ with $e(u)\ge m$ for all $u\in\mathcal B_{n(m)}$. Let
$$
b(m_0+m)=\max\{k(e(u)):u\in\mathcal B_{n(m)}\},
$$
and define $b$ arbitrarily below $m_0$.

Let $x\in X$. For all sufficiently large $m$ there is $u\in\mathcal B_{n(m)}$ with $x\in u$. Put $j=e(u)$. Since $j\ge m$,
$$
x\in W_{j,k(j)}\subseteq V_{m_0+m,k(j)}\subseteq V_{m_0+m,b(m_0+m)}. \qquad\blacksquare
$$
