---
value: false
status: lean
lean: TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
---
In fact the sum of $X=\mathbb R\setminus\{1/n:n\ge 1\}$ with any
nonempty compact space $K$ cannot carry a compatible linear order $\prec$.

Suppose otherwise. Reverse the order if necessary so that some $u\in X$
precedes a point of $K$. By compactness there is a first point $p$ of $K$
after $u$. Since $K$ is open, $p$ has an immediate predecessor $x\in X$.
Indeed, choose a lower bound of a basic neighbourhood of $p$ contained in
$K$, taking the bound at least as large as $u$ in the order $\prec$.
There is no point strictly between this bound and $p$.

In the usual real order choose $a<x$ with $[a,x]\subseteq X$. Such a
left interval exists even at $0$. Its connectedness makes it convex for
$\prec$, so $a\prec x$, since otherwise the interval would contain $p$.
The $\prec$-open interval from $a$ to $p$ is then a neighbourhood of $x$
contained in $[a,x]$. This is impossible since $X$ is dense in the real
line and so has points arbitrarily close to $x$ from the right. $\blacksquare$
