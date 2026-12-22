---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.not_cozero
---
Let $f:X\to\mathbb R$ be continuous. If $p\le q$ in the ordered set, then $p$ lies in the closure
of $q$, so $f(p)=f(q)$. We have $(x,0)<(x+\{i^-\},2)$ and $(x,1)<(x+\{j^+\},3)$, and the points
$(x,0),\dots,(x,3)$ form a chain. So $f$ is constant on the ordered set.

*Claim: if $f(\hat e)=0$ for infinitely many $e$, then $f$ vanishes on the ordered set.*
Otherwise $\{f\ne0\}$ is an open set containing the ordered set, and it contains some $\hat e$
with $f(\hat e)=0$ by the [accumulation property](index.md). This is a contradiction.

Let $e_0,e_1,\dots$ be distinct elements of $G$. Define $f(\hat e_n)=1/(n+1)$ and $f=0$ elsewhere.
This is continuous. Indeed, let $O\subseteq\mathbb R$ be open. If $0\notin O$, then $f^{-1}(O)$
is a set of points $\hat x$. If $0\in O$, then $f^{-1}(O)$ contains all but finitely many points
of $X$ and the whole ordered set. In both cases it is open.

Suppose that the cozero set $U=\{\hat e_n:n\ge0\}$ of $f$ has a disjoint cozero set $V$, the
cozero set of $g$, with $U\cup V$ dense. Then $g(\hat e_n)=0$ for all $n$, and $g$ vanishes on
the ordered set by the claim. Every other $\hat x$ is isolated, so it belongs to $V$. For each
$n$ the open set $\{|g|<1/(n+1)\}$ contains the ordered set. By the accumulation property only
finitely many $x$ satisfy $|g(\hat x)|\ge1/(n+1)$. Hence $V$ contains only countably many points
$\hat x$, and $G$ is countable, a contradiction. $\blacksquare$
