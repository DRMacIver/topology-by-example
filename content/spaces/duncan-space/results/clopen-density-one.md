---
name: Nonempty clopen sets contain a point of density one
status: lean
lean: TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
---
## Statement

Every nonempty subset of $X$ that is both open and closed contains a point $x$
with $\delta(x)=1$.

## Proof

For $x\in X$ let $A_x=\{x_0,x_1,\ldots\}$ be its set of values, an infinite set
of positive integers with $N(m,x)=|A_x\cap[0,m)|$. Conversely, every infinite
set $A$ of positive integers for which $|A\cap[0,m)|/m$ converges is $A_x$ for
exactly one $x\in X$, its increasing enumeration. A point $y$ *agrees with* a set
$F\subseteq\mathbb N$ *below* $n$ if $A_y\cap[0,n)=F\cap[0,n)$.

We first prove three facts about $X$, then construct a point of density one in a
given nonempty set $C$ that is both open and closed.

*(a) Neighbourhoods.* If $W$ is a neighbourhood of $x$, there are $M\ge1$ and
$\varepsilon>0$ such that $W$ contains every $y\in X$ that agrees with $A_x$
below $M$ and satisfies $|\delta(y)-\delta(x)|<\varepsilon$. Indeed, $W$
contains a ball $B(x,r)$. Choose $n$ with $1/(n+1)<r/2$, and put $M=x_n$ and
$\varepsilon=r/2$. If $y$ agrees with $A_x$ below $M$, the $n$ smallest elements
of $A_y$ are $x_0,\ldots,x_{n-1}$, so $y$ and $x$ have the same first $n$ terms.
Then $d(x,y)<1/(n+1)+r/2<r$ when also $|\delta(y)-\delta(x)|<r/2$.

*(b) Convergence.* If $y^{(n)}$ agrees with $A_x$ below $n$ for every $n$, and
$\delta(y^{(n)})\to\delta(x)$, then $y^{(n)}\to x$. Indeed, for each $k\ge1$ and
every $n>x_{k-1}$, the point $y^{(n)}$ has the same first $k$ terms as $x$, so
the first term of $d(x,y^{(n)})$ is at most $1/(k+1)$, while the second tends
to zero.

*(c) Prescribed densities.* For every $n\ge1$, every set $F$ of positive
integers and every $r\in(0,1]$ there is $y\in X$ that agrees with $F$ below
$n$ and has $\delta(y)=r$. Let
$$J=\{k\in\mathbb N:\lfloor rk\rfloor<\lfloor r(k+1)\rfloor\}.$$
Since $r\le1$, consecutive values of $\lfloor rk\rfloor$ differ by at most one,
so $|J\cap[0,m)|=\lfloor rm\rfloor$ and $|J\cap[0,m)|/m\to r$. Let $A$ consist
of the elements of $F$ below $n$ and the elements of $J$ from $n$ on. The
counting functions of $A$ and $J$ differ by at most $n$, so
$|A\cap[0,m)|/m\to r$ as well. As $r>0$, the set $A$ is infinite, and
$0\notin A$ because $0\notin F$ and $n\ge1$. So $A=A_y$ for a point $y$ as required.

*Setup.* Let $C$ be nonempty, open and closed, and let $x^0\in C$. Apply (a) to
the neighbourhood $C$ of $x^0$ to obtain $M\ge1$ and $\varepsilon>0$, and put
$\alpha=\min\{\delta(x^0)+\varepsilon/2,1\}$, so that $0<\alpha\le1$ and
$|\alpha-\delta(x^0)|<\varepsilon$.

*Claim 1: if $H$ is a set of positive integers that agrees with $A_{x^0}$ below
$M$, then for every $n$ some point of $C$ with density $\alpha$ agrees with $H$
below $n$.* Apply (c) to $F=H$ and $r=\alpha$, with $\max\{n,M\}$ in place of
$n$. The resulting point has density $\alpha$, agrees with $H$ below $n$, and
agrees with $A_{x^0}$ below $M$, so it lies in $C$ by the choice of $M$ and
$\varepsilon$.

*The set $G$.* Decide the membership of $0,1,2,\ldots$ in a set $G$ in turn. For
$k<M$, put $k\in G$ exactly when $k\in A_{x^0}$. For each $n$, once
$G\cap[0,n)$ is decided, let $s_n$ be the supremum of $\delta(y)$ over the points
$y\in C$ that agree with $G$ below $n$; this depends only on $G\cap[0,n)$. For
$n\ge M$, put $n\in G$ exactly when
$$|G\cap[0,n)|\le n\,s_n.$$
Then $G$ is a set of positive integers, since $0<M$ and $0\notin A_{x^0}$, and it
agrees with $A_{x^0}$ below $M$. By Claim 1 with $H=G$, each supremum is over a
nonempty set containing a point of density $\alpha$; hence $\alpha\le s_n\le1$.
Agreeing below a larger $n$ is a stronger condition, so $(s_n)$ is nonincreasing.
Therefore $s_n\to t$ for some $t\in[\alpha,1]$.

*Claim 2: $G=A_p$ for a point $p\in X$ with $\delta(p)=t$.* Put
$S_n=|G\cap[0,n)|$. For $n\ge M$, $S_{n+1}=S_n+1$ if $S_n\le n\,s_n$ and
$S_{n+1}=S_n$ otherwise. By the theorem on
[running averages of greedy zero-one sequences](../../../theorems/greedy-running-average.md),
$S_n/n\to t$. As $t\ge\alpha>0$, the set $G$ is infinite, so $G=A_p$ for a point
$p\in X$ with $\delta(p)=t$.

*Claim 3: $p\in C$.* For each $n$ choose $y^{(n)}\in C$ that agrees with $G$
below $n$ and has $\delta(y^{(n)})>s_n-1/(n+1)$. Since also
$\delta(y^{(n)})\le s_n$, we get $\delta(y^{(n)})\to t=\delta(p)$, and
$y^{(n)}\to p$ by (b). As $C$ is closed, $p\in C$.

*Claim 4: $\delta(p)=1$.* Suppose $t<1$. Apply (a) to the neighbourhood $C$ of
$p$ to obtain $M'\ge1$ and $\varepsilon'>0$, and put
$r=\min\{t+\varepsilon'/2,1\}$, so that $t<r\le1$. For each $n$, (c) applied to
$F=G$ and $r$, with $\max\{n,M'\}$ in place of $n$, gives a point of density $r$
that agrees with $G$ below $n$ and with $G=A_p$ below $M'$, so lies in $C$. Hence
$s_n\ge r$ for every $n$, and $t\ge r>t$, a contradiction. So
$\delta(p)=1$, and $p\in C$ is the required point. $\blacksquare$
