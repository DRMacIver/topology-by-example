---
value: true
status: lean
lean: inferInstance
---
Let $r\colon X\to X$ be a retraction onto $L\subseteq X$, and let $S=L\cap C$. We verify the three conditions for
$X\setminus L$ to be open.

**The points $d_n$.** *If $z_{n,m}\in L$ for infinitely many $m$, then $d_n\in L$.* For these $m$ the points
$z_{n,m}=r(z_{n,m})$ converge to $p=r(d_n)\in L$. Suppose that $p\ne d_n$. Then the set of all points of
$\{d_n\}\cup\{z_{n,m}:m\in\mathbb N\}$ other than $p$ [is closed](index.md) and does not contain $p$. So its
complement is a neighbourhood of $p$ containing at most one of the points $z_{n,m}$. This is a contradiction.

**The trace is closed.** Suppose that there is a point $x\in\overline S\setminus S$, where closures are taken in $C$.
We proceed in four steps.

*Step 1: if $y\in\overline S\setminus S$ and $D\subseteq C$ is closed in $X$, then some neighbourhood of $y$ in $C$ is
disjoint from $S\cap D$.* Let $V$ be an open set containing $r(y)$. Then $r^{-1}(V)$ contains a neighbourhood $N$ of
$y$ in $C$, and $s=r(s)\in V$ for all $s\in S\cap N$. Suppose first that $r(y)\in C$. Since $r(y)\in L$, we have
$r(y)\ne y$. Choose an open and closed set $O\subseteq C$ with $r(y)\in O$ and $y\notin O$. For $V=O^{*}$ we get
$S\cap N\subseteq O$, so $S$ misses the neighbourhood $N\setminus O$ of $y$. This contradicts $y\in\overline S$. So
$r(y)\notin C$. We can take $V=X\setminus D$, and then $S\cap N\cap D=\varnothing$.

*Step 2: every neighbourhood of $x$ in $C$ contains a point of $S$ that is not of the form $x^{(l)}$.* Suppose that
$G$ is an open and closed neighbourhood of $x$ in $C$ such that every point of $S\cap G$ is of the form $x^{(l)}$. As
$x\in\overline S\setminus S$, the set $S\cap G$ is infinite. So it contains $x^{(k)}$ and $x^{(l)}$ for some distinct
$k,l>0$. Let $T$ be the set of all $y\in G$ with $y(\kappa_k)\ne x(\kappa_k)$. This is an open and closed subset of
$C$ with $T\cap S=\{x^{(k)}\}$.

The set $T^{*}\cap L$ is closed in $X$. Indeed, its trace on $C$ is $\{x^{(k)}\}$. Let $d_n\notin T^{*}\cap L$. If
$d_n\notin T$, then no $z_{n,m}$ lies in $T^{*}$. If $d_n\in T$, then $d_n\notin L$, and so $z_{n,m}\notin L$ for all
but finitely many $m$ by the first part. Since $r$ has its values in $L$, the set
$$
  E=r^{-1}(T^{*})=r^{-1}(T^{*}\cap L)
$$
is open and closed in $X$. It contains $x^{(k)}=r(x^{(k)})$.

We show that *$y\in E\cap C$ and $j>0$ imply $y^{(j)}\in E$*. Otherwise the set of all $w\in E\cap C$ with
$w^{(j)}\notin E$ is nonempty and open in $C$. So it contains some $d_n$. Both $d_n$ and $d_n^{(j)}$ belong to
$F_{n,0}$. If $z_{n,0}\in E$, then the closed set $E\cap C$ is dense in $F_{n,0}$ and hence contains $F_{n,0}$, but
$d_n^{(j)}\notin E$. If $z_{n,0}\notin E$, then in the same way $F_{n,0}\cap E=\varnothing$, but $d_n\in E$. This is a
contradiction.

It follows that $x=(x^{(k)})^{(k)}\in E$ and then that $x^{(l)}\in E$. As $x^{(l)}\in L$, we get
$x^{(l)}\in T^{*}\cap S=\{x^{(k)}\}$. But $l\ne k$.

*Step 3: choice of points.* Let $N$ be the closed set of all $y\in C$ with $y(\kappa_l)=x(\kappa_l)$ for all $l$. Two
different members of a sequence $b_{n,m,i}$ differ at some coordinate $\kappa_l$, so $N$ contains at most one of them.
Hence $N$ is closed in $X$. By step 1 there is an open and closed neighbourhood $G$ of $x$ in $C$ with
$G\cap N\cap S=\varnothing$. Enumerate the countably many sequences $b_{n,m,i}$ as $\beta_0,\beta_1,\dots$ For each
$M\in\mathbb N$ we choose a point $s_M\in S\cap G$ such that

- $s_M(\kappa_l)=x(\kappa_l)$ for all $l<M$, and
- $s_M$ is not a member of any of the sequences $\beta_t$ with $t<M$.

This is possible. If $\beta_t$ converges to a point other than $x$ in $C$, then some neighbourhood of $x$ contains no
member of $\beta_t$ except possibly $x$ itself, and $x\notin S$. If $\beta_t$ converges to $x$, then all its members
are of the form $x^{(l)}$. So a suitable $s_M$ exists by step 2.

*Step 4: conclusion.* As $C$ is compact, the sequence $(s_M)$ has a cluster point $e\in C$. Then $e\in G\cap N$, and
so $e\notin S$, but $e\in\overline S$. Let $D=N\cup\{s_M:M\in\mathbb N\}$. This set is closed in $C$. Indeed, let
$y\in C\setminus D$. Then $y(\kappa_l)\ne x(\kappa_l)$ for some $l$. The points of $D$ with the same value as $y$ at
$\kappa_l$ are among $s_0,\dots,s_l$, so $y\notin\overline D$. The set $D$ contains only finitely many members of each
sequence $\beta_t$, since $N$ contains at most one of them and $s_M$ can be a member of $\beta_t$ only for $M\le t$.
So $D$ is closed in $X$. By step 1, some neighbourhood of $e$ contains no point of $S\cap D$. But it contains $s_M$
for some $M$. This contradiction shows that $S$ is closed in $C$.

**The points $z_{n,m}$.** Suppose that $z_{n,m}\notin L$ and that $b_{n,m,i}(l)\in L$ for some $i$ and infinitely many
$l$. Let $p=r(z_{n,m})\in L$.

*Case $p\in C$.* Choose $l$ such that $y=b_{n,m,i}(l)$ is in $L$ and different from $p$, and an open and closed set
$O\subseteq C$ with $p\in O$ and $y\notin O$. As $r(y)=y$, the set $r^{-1}((C\setminus O)^{*})$ contains a
neighbourhood of $y$ in $C$. Since $y\in F_{n,m}$, this neighbourhood contains a point $q_{n,m,i'}$. The points
$b_{n,m,i'}(l')$ converge to $q_{n,m,i'}$ and to $z_{n,m}$ as $l'\to\infty$. So for large $l'$ their images under $r$
lie in $(C\setminus O)^{*}$ and in $O^{*}$. But these sets are disjoint.

*Case $p=z_{k,j}$.* Then $(k,j)\ne(n,m)$, as $z_{n,m}\notin L$. The set
$$
  B=\{z_{n,m},q_{n,m,i}\}\cup\{b_{n,m,i}(l):l\in\mathbb N\}
$$
is closed in $X$, because it has a closed trace on $C$ and contains no member of any sequence $b_{k',j',i'}$ with
$(k',j')\neq(n,m)$. It does not contain $p$. So $r(b_{n,m,i}(l))\notin B$ for all large $l$. But
$r(b_{n,m,i}(l))=b_{n,m,i}(l)\in B$ for infinitely many $l$. $\blacksquare$
