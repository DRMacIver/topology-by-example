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

*Filtered families.* Let $\mathcal K$ be a filtered family of compact subsets of $X$ and let $U$ be an open set with
$\bigcap\mathcal K\subseteq U$. For every finite $F\subseteq X\setminus U$ some member of $\mathcal K$ misses $F$,
since each point of $F$ is missing from some member and $\mathcal K$ is filtered.

If $p\notin U$, choose $A\in\mathcal K$ with $p\notin A$, and otherwise let $A\in\mathcal K$ be arbitrary. Then
$A\setminus U$ is a compact set without $p$, so it lies in $S\times\{0,\dots,m\}$ for some $m$. Choose
$B\in\mathcal K$ that contains none of the points $(\infty,n)$ with $n\le m$ that lie outside $U$. Let
$C\in\mathcal K$ with $C\subseteq A\cap B$. Then $C\setminus U$ is compact, lies in finitely many copies and contains
no point $(\infty,n)$. So it is finite. Choose $D\in\mathcal K$ that misses $C\setminus U$, and $K\in\mathcal K$ with
$K\subseteq C\cap D$. Then $K\subseteq U$. $\blacksquare$
