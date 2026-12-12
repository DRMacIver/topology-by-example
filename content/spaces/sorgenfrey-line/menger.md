---
value: false
status: lean
lean: TopologyByExample.MengerMore.sorgenfrey
---
**A tree of covers.** Suppose each node $s$ of a rooted tree carries an increasing open cover $(U_s(k))_{k\in\mathbb N}$ of $X$, with one child $s^\frown k$ for each $k$. Suppose that for every sequence $b$ of natural numbers, the branch starting at the root $s_0$ and taking $s_{i+1}=s_i^\frown b(i)$ misses a point, in the sense that
$$
x\notin U_{s_i}(b(i))\qquad\text{for all }i
$$
for some $x\in X$ depending on $b$. We show that $X$ cannot be Menger.

To obtain a fixed sequence of covers, define $V_s^0(k)=U_s(k)$ and
$$
V_s^{n+1}(k)=\bigcup_{j\le k}\left(U_s(j)\cap
\bigcap_{i\le j} V_{s^\frown i}^n(k)\right).
$$
For each $n,s$ these sets are open, increase with $k$ and cover $X$. Indeed, once $x\in U_s(j)$, take $k\ge j$ large enough for the finitely many child covers in the intersection, using induction on $n$.

If $X$ were Menger, we could choose $b(n)$ so that the sets $V_{s_0}^n(b(n))$ cover $X$, since each finite selection from an increasing cover is contained in one member. Follow the branch given by $b$ and take its missed point $x$. By induction on $n$,
$$
x\notin V_{s_i}^n(b(i+n))\qquad\text{for every }i.
$$
The base case is the choice of $x$. At depth $n+1$ any contributing $j$ with $x\in U_{s_i}(j)$ must exceed $b(i)$. Thus the intersection requires membership in $V_{s_{i+1}}^n(b(i+1+n))$, contrary to induction. Taking $i=0$ contradicts the cover at the root.

**Rational cuts.** Suppose $g\colon X\to\mathbb R$ is continuous and $D\subseteq X$ satisfies two conditions. First, $g[D]$ contains every irrational in $(0,1/4)$. Second, for each rational $q$ the set
$$
(X\setminus D)\cup\{x:g(x)\ge q\}
$$
is open. Start with the interval $[0,1/4]$ and enumerate the rationals as $(q_n)$. At a node $s$ at level $n$ with interval $[a,r]$ and rational right endpoint $r$, use the increasing open cover
$$
U_s(k)=(X\setminus D)\cup\{x:g(x)\ge r\}\cup\{x:g(x)<r-1/(k+1)\}.
$$
For its $k$th child take a nondegenerate closed interval with rational right endpoint contained in
$$
\bigl(\max\{a,r-1/(k+1)\},r\bigr)\setminus\{q_n\}.
$$
Along any branch the nested intervals have a common point $t$. It lies in $(0,1/4)$ and is irrational, since every rational is excluded at some stage. Take $x\in D$ with $g(x)=t$. Each child interval puts $t$ in the gap left by its parent's selected set, so $x$ is missed throughout the branch.

For the Sorgenfrey line take $D=X$ and $g$ the identity into the usual real line. It is continuous, and each ray $[q,\infty)$ is open in the Sorgenfrey topology. Thus the tree applies. $\blacksquare$
