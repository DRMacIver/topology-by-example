---
value: true
status: lean
lean: inferInstance
---
Let $r\colon X\to X$ be a retraction onto $L\subseteq X$. Let $X'$ be the finer Hausdorff topology with [the same
compact sets](results/compact-sets.md). It is a $k_1$-space, so $r$ is [continuous as a
map](../../theorems/finer-hausdorff-topology-same-compact-sets.md) $X'\to X'$. Hence $L=\{x:r(x)=x\}$ is closed in
$X'$. This means that $L\cap C$ is closed in $C$ and that $d_n\notin L$ implies $z_{n,m}\notin L$ for all but finitely
many $m$.

Suppose that $L$ is not closed in $X$. Then there is a point $z_{n,m}\notin L$ such that $C\setminus L$ is not dense
in $F_{n,m}$. So there is an open set $W\subseteq C$ that meets $F_{n,m}$ with $W\cap F_{n,m}\subseteq L$. Let
$p=r(z_{n,m})\in L$. We use the following consequence of continuity.

(∗) *If $V\subseteq X$ is an open set containing $p$ and $W'\subseteq W$ is an open set that meets $F_{n,m}$, then $V$
meets $W'\cap F_{n,m}$.* Indeed, $r^{-1}(V)$ is a neighbourhood of $z_{n,m}$, so it contains a point $y\in W'\cap
F_{n,m}$. Then $y\in L$ and $y=r(y)\in V$.

*Case $p\in C$.* Since $W\cap F_{n,m}$ is infinite, it contains a point $y\ne p$. Choose an open and closed set
$O\subseteq C$ with $p\in O$ and $y\notin O$. Then (∗) fails for $V=O\cup\{z_{k,j}:F_{k,j}\subseteq O\}$ and
$W'=W\setminus O$.

*Case $p=z_{k,j}$.* Then $(k,j)\ne(n,m)$, as $z_{n,m}\notin L$. We find an open and closed set $W'\subseteq W$ that meets
$F_{n,m}$ such that $C\setminus(W'\cap F_{n,m})$ is dense in $F_{k,j}$. Then
$$
  V=(C\setminus(W'\cap F_{n,m}))\cup\{z_{k,j}\}\cup\{z_{k',j'}:F_{k',j'}\cap W'\cap F_{n,m}=\varnothing\}
$$
is an open set containing $p$, and (∗) fails for $V$ and $W'$.

- Let $k\ne n$ or $j<m$. For $t>j$ let $\alpha_t(n)=m$ and $\alpha_t(i)=t$ for $i\ne n$. These infinitely many
  coordinates are fixed on $F_{n,m}$ and free on $F_{k,j}$. So every nonempty relatively open subset of $F_{k,j}$
  contains a point outside $F_{n,m}$. Hence $C\setminus F_{n,m}$ is dense in $F_{k,j}$, and any open and closed
  $W'\subseteq W$ that meets $F_{n,m}$ will do.
- Let $k=n$ and $j>m$. There are infinitely many coordinates $\alpha$ with $\alpha(n)=j$. They are free on $F_{n,m}$
  and fixed on $F_{n,j}$. So $W\cap F_{n,m}$ contains a point $y$ with $y(\alpha)\ne d_n(\alpha)$ for such an
  $\alpha$. Choose an open and closed set $W'$ with $y\in W'\subseteq W$ on which the coordinate $\alpha$ is constant.
  Then $W'$ misses $F_{n,j}$. $\blacksquare$
