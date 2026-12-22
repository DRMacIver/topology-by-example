---
value: true
status: lean
lean: inferInstance
---
Call a point $(e,n)$ with $e\in Y$ isolated in $Y$ *special*. These points are isolated in $X$. Let $E$ be the set of all
special points.

*A criterion.* Let $x\in U$ with $U$ open. Suppose that there is an open $M$ with $x\in M\subseteq U$ such that every point
outside $U$ lies in $\overline{E\setminus M}$. Then $G=\operatorname{int}\overline M$ is a regular open neighbourhood of $x$.
If some $y\in G$ were outside $U$, then $G$ would contain a point of $E\setminus M$. This point is isolated and belongs to
$\overline M$, hence to $M$, a contradiction. So $G\subseteq U$. It remains to find such an $M$.

*Special points near a given point.* For $y\in Y$ define $\sigma(y)$ as follows. For a node $t$ let $\sigma(t)$ be the set
of all stops over $t$. Let $\sigma(s(t,\lambda))=\{s(t,\mu):\mu\le\lambda\}$. For an infinite sequence $c$ let
$\sigma(c)=\{c\}$. Every neighbourhood of $y$ contains a point of $\sigma(y)$ isolated in $Y$, namely a stop with successor
index or index $0$, or $y$ itself. If $V(t,\beta)$ meets $\sigma(y)$, then $y\in V(t,\beta)$. If $[t]$ meets $\sigma(y)$,
then $y\in[t]$.

Let $q_k=s((0,\dots,0),0)$, with $k$ zeros in the node. These are isolated points of $Y$. By the
[description of compact sets](results/tree-compact-sets.md) they converge to $\infty$ in $K$. No $q_k$ belongs to a set
$V(t,\beta)$ or $V(t,\beta,\lambda)$. In particular $E$ is dense in $X$, since every neighbourhood of $p$ meets a copy of
$K$.

*The point $p$.* Let $p\in U$. For a node $t$ choose $\beta_t$ and $m_t$ with $V(t,\beta_t)\times\{n\}\subseteq U$ for
$n\ge m_t$. For an infinite sequence $c\in Z$ choose $m_c$ with $(c,n)\in U$ for $n\ge m_c$. Let $M$ consist of $p$, of
the sets $V(t,\beta_t)\times\{n\}$ with $n\ge m_t$, and of the points $(c,n)$ with $c\in Z$ and $n\ge m_c$. It is open and
contained in $U$. Let $(y,n)\notin U$. If $y=\infty$, then the points $(q_k,n)$ lie outside $M$ and converge to $(y,n)$.
Otherwise no point $(e,n)$ with $e\in\sigma(y)$ belongs to $M$. For $e\in V(t,\beta_t)$ with $n\ge m_t$ would give
$y\in V(t,\beta_t)$ and $(y,n)\in U$, and if $e$ is an infinite sequence, then $e=y$. So
$(y,n)\in\overline{E\setminus M}$.

*A point $(\infty,n)$.* Let $(\infty,n)\in U$ and $C=\{y\in Y:(y,n)\notin U\}$, a compact set. Let
$H=C\cup\bigcup_{y\in C}\sigma(y)$. We show that $H$ is compact.

- *It is closed.* Let $t\notin H$ be a node. Some $V(t,\beta)$ misses $C$, and then it misses $H$ by the property of
  $\sigma$ above. Let $s(t,\lambda)\notin H$ with $\lambda>0$. Some $V(t,\beta,\lambda)$ misses $C$. Suppose that it
  contains a point $e\in\sigma(y)$ with $y\in C$. If $e\in[t\alpha]$ with $\beta<\alpha<\lambda$, then $y\in[t\alpha]$,
  which is impossible. So $e=s(t,\mu)$ with $\beta<\mu\le\lambda$, and $y=t$ or $y=s(t,\nu)$ with $\nu\ge\mu$. In the
  first case, and in the second for $\nu\ge\lambda$, we get $s(t,\lambda)\in\sigma(y)\subseteq H$. For $\nu<\lambda$ we get
  $y\in V(t,\beta,\lambda)$. Both are impossible.
- *It is compact.* Let $c$ be an infinite sequence and choose $n$ with $C\cap[c|n]\subseteq\{c\}$. A point of
  $\sigma(y)\cap[c|n]$ with $y\in C$ gives $y\in[c|n]$, so $y=c$. Hence $H\cap[c|n]\subseteq\{c\}$, and the description of
  compact sets applies.

Let $M=(K\setminus H)\times\{n\}$, an open set contained in $U$. The points $p$ and $(x,k)$ with $k\ne n$ lie in the
closure of the special points in the copies other than the $n$th. A point $(y,n)\notin U$ has $y\in C$ and
$\sigma(y)\subseteq H$, so it lies in $\overline{E\setminus M}$.

*A point $(y,n)$ with $y\in Y$.* Let $(y,n)\in U$. There is an open and closed set $B\subseteq Y$ with $y\in B$ and
$B\times\{n\}\subseteq U$ that contains only finitely many $q_k$. If $y$ is isolated take $B=\{y\}$. Otherwise take a
suitable set $V(t,\beta)$ or $V(t,\beta,\lambda)$. The latter is closed since it equals
$L(t,\lambda)\setminus(L(t,\beta)\cup[t\lambda])$ in the notation of the proof that $Y$ is
[Hausdorff](results/tree-separation.md). Let $M=B\times\{n\}$. The points outside the $n$th copy are treated as before. The
point $(\infty,n)$ is the limit of the points $(q_k,n)$, almost all of which lie outside $M$. If $(w,n)\notin U$ with
$w\in Y$, then $w\in Y\setminus B$, which is open. So every neighbourhood of $(w,n)$ contains a special point outside $M$.
$\blacksquare$
