---
name: Tietze extension for separable Banach spaces
kind: general
concerns: {properties: [normal, separable]}
status: lean
lean: TopologyByExample.BanachExtension.tietze
---
## Statement

Let $A$ be closed in a [normal](../properties/normal.md) space $X$.
Every continuous map $f:A\to E$ into a [separable](../properties/separable.md)
real Banach space extends continuously to $X$.

## Proof

First fix $\varepsilon>0$ and a dense sequence $(y_n)$ in $E$.
Choose continuous $u_n:X\to[0,1]$ taking the values $1$ and $0$
on the two disjoint closed sets
$$
\{a\in A:\|f(a)-y_n\|\le\varepsilon/2\},\qquad
\{a\in A:\|f(a)-y_n\|\ge\varepsilon\}
$$
respectively. Put $w_n=2^{-n}u_n/(1+\|y_n\|)$. Both
$w=\sum_n w_n$ and $v=\sum_n w_n y_n$ converge uniformly to
continuous functions on $X$. At each $a\in A$ at least one term of
$w(a)$ is positive, and each positive term comes from a point $y_n$
within $\varepsilon$ of $f(a)$. Thus
$$
\|v(a)-w(a)f(a)\|\le\varepsilon w(a).
$$
The real Tietze theorem extends $1/w$ from $A$ to a continuous
function $r$ on $X$. Now $rv$ approximates $f$ within $\varepsilon$
on $A$.

Choose such approximations $g_n$ with errors at most $2^{-n}$.
On $A$ the increments $g_{n+1}-g_n$ have norm at most
$R_n=2^{-(n+1)}+2^{-n}$. Apply the radial retraction
$$
z\longmapsto \frac{R_n}{\max(R_n,\|z\|)}z
$$
to each increment on $X$, obtaining continuous maps $d_n$.
The series $g_0+\sum_n d_n$ converges uniformly on $X$ and
telescopes on $A$ to $f$. $\blacksquare$
