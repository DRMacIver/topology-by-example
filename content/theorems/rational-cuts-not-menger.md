---
name: 'An obstruction to the Menger property from rational cuts'
kind: general
status: lean
lean: TopologyByExample.MengerMore.cuts
concerns:
  properties: [menger]
---
## Statement

Let $g\colon X\to\mathbb R$ be continuous and $D\subseteq X$.
Suppose $g[D]$ contains every irrational in $(0,1/4)$ and the sets
$$
(X\setminus D)\cup\{x:g(x)\ge q\}
$$
are open for all rational $q$. Then $X$ is
[not Menger](../properties/menger.md).

## Proof

We first design successive open covers in response to finite
selections, then turn them into a single sequence of covers.

*Leaving a gap.* Enumerate the rationals as $(q_n)_{n\ge0}$. Start
with the interval $[0,1/4]$. At a node $s$ of depth $n$ with interval
$[a,b]$ and rational $b$, use the increasing open cover
$$
U_s(k)=(X\setminus D)\cup\{x:g(x)\ge b\}
       \cup\{x:g(x)<b-1/(k+1)\}, \qquad k\ge0 .
$$
For the child $s^\frown k$ choose a nondegenerate closed interval
with rational endpoints inside
$(\max\{a,b-1/(k+1)\},b)\setminus\{q_n\}$. Along any infinite
branch the intervals share a point $t$. It lies strictly between
$0$ and $1/4$ and is irrational because each rational is discarded.
A point $x\in D$ with $g(x)=t$ misses every member indexed by the
branch at the successive nodes.

*Fixing the covers in advance.* Put $V_s^0(k)=U_s(k)$ and define
$$
V_s^{m+1}(k)=\bigcup_{j\le k}
  \left(U_s(j)\cap\bigcap_{i\le j}V_{s^\frown i}^m(k)\right).
$$
By induction on $m$ these are increasing open covers in $k$.
Indeed, given a point, first choose $j$ covering it in $U_s$,
then take $k\ge j$ large enough for the finitely many covers of
the indicated children.

If $X$ were Menger, the covers at the root $s_0$ would give indices
$b_m$ with $\bigcup_m V_{s_0}^m(b_m)=X$, by bounding each finite
selection by a single member. Take the branch
$s_{n+1}=s_n^\frown b_n$ and its missed point $x$. Inductively
$x\notin V_{s_n}^m(b_{n+m})$ for every $n$. The case $m=0$ holds
by choice of $x$. At the next step a contributing $j$ would exceed
$b_n$ since $x\notin U_{s_n}(b_n)$. The intersection would require
$x\in V_{s_{n+1}}^m(b_{n+1+m})$, contrary to induction. At $n=0$
this contradicts the cover of $X$. $\blacksquare$
