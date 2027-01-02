---
name: 'Lifting subsequential limits through a compact first-countable fibre'
kind: general
concerns:
  properties: [first-countable, compact, t2]
status: lean
lean: TopologyByExample.Alpha.Fibres.lift_sequence
---
## Statement

Let $f:X\to Y$ be a closed map with $X$ Hausdorff and
$F=f^{-1}\{y\}$ compact and first countable in its subspace topology.
If $f(u_n)\to y$, then for some $x\in F$ and some $e(n)\ge n$,
$u_{e(n)}\to x$.

## Proof

*Controlling lifts.* We show first that for each $x\in F$ there are decreasing open
neighbourhoods $V_n$ of $x$ in $X$ such that
$$
 v_n\in V_n,\quad f(v_n)\to y\quad\Longrightarrow\quad v_n\to x.
$$

Fix $x\in F$. Take a decreasing relative neighbourhood base
$B_n$ at $x$ in $F$. Separate $x$ in $X$ from the compact space
$F\setminus\operatorname{int}_F B_n$. This gives a closed
neighbourhood $D_n$ of $x$ with $D_n\cap F\subseteq B_n$.
Let $V_n$ be the intersection of the interiors of the first $n+1$
sets $D_i$.

Given an open neighbourhood $W$ of $x$, choose $i$ with
$B_i\subseteq W$. The set $f(D_i\setminus W)$ is closed and
misses $y$. Hence eventually $f(v_n)$ misses it and $v_n\in D_i$,
so $v_n\in W$. This proves the displayed implication.

*Finding the limit.* Put $H_n=\overline{\{u_m:m\ge n\}}$.
The closed set $f(H_n)$ contains the image of a tail, so it
contains $y$. Thus the $H_n$ meet $F$ and by compactness have a
common point $x$ in $F$. Choose $e(n)\ge n$ with $u_{e(n)}\in V_n$.
The implication just proved gives $u_{e(n)}\to x$. One can pass
to a subsequence along which the indices $e(n)$ increase strictly.
$\blacksquare$

The sets $V_n$ need not form a neighbourhood base at $x$ in
$X$. For instance take the identity map of a Hausdorff space
which is not first countable, at a point with no countable base.
Its fibres are singletons.

The same neighbourhoods control
[paired diagonals](alpha-paired-proper.md) and
[strong Fréchet selection](strong-frechet-proper-images.md).
