---
value: true
status: lean
lean: inferInstance
---
*Compact sets without the special points.* Let $C\subseteq S$ be compact with $\infty\notin C$. We show that $C$ is
finite. Otherwise $C$ contains a countably infinite set $D$. For every $D'\subseteq D$ the set $D'\cup\{\infty\}$ is
closed in $S$, because countable subsets of $Z$ are closed. The open sets
$S\setminus((D\setminus\{d\})\cup\{\infty\})$ with $d\in D$ cover $C$, and each contains only one point of $D$. So no
finite subfamily covers $C$, a contradiction.

A compact set $C\subseteq X$ with $p\notin C$ lies in $S\times\{0,\dots,m\}$ for some $m$, since these sets are open
in $X$ and increase with $m$.

*Intersections.* Let $C,D\subseteq X$ be compact. Suppose first that $p\notin C\cap D$. Then $C\cap D$ lies in
finitely many copies of $S$. Let $C_n,D_n\subseteq S$ be the traces on the $n$th copy, which are compact. If
$\infty\in C_n\cap D_n$, then $C_n\cap D_n$ [is compact](index.md). Otherwise one of $C_n,D_n$ is finite, and so is
$C_n\cap D_n$. So $C\cap D$ is compact.

Now let $p\in C\cap D$. Given an open cover of $C\cap D$, choose a member $U$ containing $p$. The sets $C\setminus U$
and $D\setminus U$ are compact and do not contain $p$. By the first case $(C\cap D)\setminus U$ is compact, so
finitely many further members cover it. $\blacksquare$
