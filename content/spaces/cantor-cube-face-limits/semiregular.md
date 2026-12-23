---
value: true
status: lean
lean: inferInstance
---
Let $U\subseteq X$ be open and $x\in U$. We construct an open set $V$ with $x\in V$ and $\operatorname{int}\overline
V\subseteq U$. For each $n$ with $d_n\in U$ choose $g(n)$ such that $z_{n,m}\in U$ for all $m\ge g(n)$. For the other
$n$ let $g(n)=0$.

*Closures.* Let $D\subseteq C$ be closed. The set $D\cup\{z_{n,m}:F_{n,m}\cap D\ne\varnothing\}$ is closed in $X$,
since $F_{n,m}\cap D=\varnothing$ for all but finitely many $m$ if $d_n\notin D$. So if $V\cap C\subseteq D$ and
$F_{n,m}\cap D\neq\varnothing$ for all $z_{n,m}\in V$, then $\overline V\cap C\subseteq D$. In this case
$Q=C\cap\operatorname{int}\overline V$ is an open subset of $D$. Moreover, $z_{n,m}\in\operatorname{int}\overline V$
implies that $Q$ is dense in $F_{n,m}$.

*Case $x\in C$.* There is a finite set $A$ of coordinates such that $U$ contains all points of $C$ that agree with $x$
on $A$. The function $g$ is itself a coordinate. Let $O$ be the set of all points of $C$ that agree with $x$ on
$A\cup\{g\}$, and let $V=O\cup\{z_{n,m}\in U:F_{n,m}\subseteq O\}$. This is an open set containing $x$, and $O$ is
open and closed in $C$. So $C\cap\operatorname{int}\overline V\subseteq O\subseteq U$. Let
$z_{n,m}\in\operatorname{int}\overline V$. Then $O$ is dense in $F_{n,m}$ and closed, so $F_{n,m}\subseteq O$. In
particular $d_n\in O\subseteq U$. All points of $F_{n,m}$ have the same value at the coordinate $g$, so this
coordinate is fixed. This means that $g(n)\le m$. Hence $z_{n,m}\in U$.

*Case $x=z_{n,m}$: the construction.* Let $O=(U\cap C)\setminus F_{n,m+1}$. The coordinates $\alpha$ with
$\alpha(n)=m+1$ are free on $F_{n,m}$ and fixed on $F_{n,m+1}$. So $C\setminus F_{n,m+1}$ is dense in $F_{n,m}$. As
$U$ is dense in $F_{n,m}$ too, the open set $O$ is dense in $F_{n,m}$. The space $F_{n,m}$ is a continuous image of
$C$ under the map that replaces the values at the fixed coordinates by those of $d_n$. So it is separable, and there
is a sequence $(q_l)$ of points of $F_{n,m}\cap O$ that is dense in $F_{n,m}$. For each $l$ choose a finite set $A_l$
of coordinates such that the set $B_l$ of all points that agree with $q_l$ on $A_l$ is contained in $O$.

There are coordinates $\beta_0,\beta_1,\dots$ outside the countable set $\bigcup_lA_l$ with
$$
  \beta_l(n)=m\quad\text{and}\quad\beta_l(i)\ge\max(l,g(i))\text{ for }i\ne n.
$$
Indeed, the values at the indices $i\ne n$ can be chosen so large that $\beta_l$ differs from each member of a given
countable set. The coordinates $\beta_l$ are fixed on $F_{n,m}$. Infinitely many of them are distinct. Let
$$
  T=\bigcup_{l\in\mathbb N}\{y\in B_l:y(\beta_e)=d_n(\beta_e)\text{ for all }e\le l\}.
$$
This is an open subset of $O$. It contains all $q_l$, so it is dense in $F_{n,m}$. Hence
$V=T\cup\{z_{n,m}\}\cup\{z_{k,j}\in U:F_{k,j}\subseteq T\}$ is an open set containing $x$. Let
$Q=C\cap\operatorname{int}\overline V$. Then $Q\subseteq\overline T$, where the closure is taken in $C$.

*Claim 1: if $y\in Q$ and $y(\beta_l)\ne d_n(\beta_l)$, then $y\in\bigcup_{e<l}B_e$.* The open set $\{w\in
Q:w(\beta_l)\ne d_n(\beta_l)\}$ lies in $\overline T$ and meets only the first $l$ of the sets whose union is $T$. So
it lies in the closed set $\bigcup_{e<l}B_e$.

*Claim 2: $Q\subseteq O$.* Let $y\in Q$. As infinitely many of the $\beta_l$ are distinct, there is an $l$ such that
the value of $y$ at $\beta_l$ can be changed without leaving $Q$. So some $y'\in Q$ agrees with $y$ except possibly at
$\beta_l$ and satisfies $y'(\beta_l)\ne d_n(\beta_l)$. By claim 1, $y'\in B_e$ for some $e<l$. As $\beta_l\notin A_e$,
also $y\in B_e\subseteq O$.

*Conclusion.* By claim 2, $C\cap\operatorname{int}\overline V\subseteq U$. Let $z_{k,j}\in\operatorname{int}\overline
V$. Then $Q$ is dense in $F_{k,j}$. We show that $z_{k,j}\in U$.

- Let $k=n$ and $j=m$. Then $z_{k,j}=x\in U$.
- The case $k=n$ and $j>m$ is impossible, since then $F_{k,j}\subseteq F_{n,m+1}$ is disjoint from $O\supseteq Q$.
- Suppose that $\beta_0(k)>j$. Then $\beta_0$ is free on $F_{k,j}$, so $Q$ contains a point $y\in F_{k,j}$ with
  $y(\beta_0)\ne d_n(\beta_0)$. But all points of $\overline T$ have the value $d_n(\beta_0)$ at $\beta_0$. So this is
  impossible. In particular the case $k=n$, $j<m$ is impossible.
- In the remaining case $k\ne n$ and $g(k)\le\beta_0(k)\le j$. If $d_k\in U$, then $z_{k,j}\in U$ by the choice of
  $g$. We show that $d_k\in U$. Let $l=j+1$. Then $\beta_l(k)\ge l>j$, so $\beta_l$ is free on $F_{k,j}$. Let $y$ be
  the point of $F_{k,j}$ with $y(\beta_l)\ne d_n(\beta_l)$ that agrees with $d_k$ at all other coordinates. As $Q$ is
  dense in $F_{k,j}$, the point $y$ lies in the closure of $\{w\in Q:w(\beta_l)\ne d_n(\beta_l)\}$. By claim 1 it lies
  in $B_e$ for some $e<l$. As $\beta_l\notin A_e$, also $d_k\in B_e\subseteq U$. $\blacksquare$
