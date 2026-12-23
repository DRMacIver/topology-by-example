---
value: true
status: lean
lean: TopologyByExample.LineExtension.closedRetracts
---
*Lines are closed.* Let $L$ be a line. The set $L\cap S$ is finite and hence closed in $S$. Another line meets $L$ in
a finite set, and every infinite subset of $L$ meets $L$ in an infinite set. So $L$ is thin.

Let $f:X\to X$ be a continuous map with image $A$ that fixes the points of $A$. If $f$ is constant, then $A$ consists
of one point, and it is closed as [$X$ is T₁](t1.md).

Suppose that $f$ is not constant. For $y\in A$ the set $f^{-1}(\{y\})$ is a proper closed subset of $X$, so it is thin
and hence countable. The set $X$ is the union of these sets, so $|X|\le|A|\cdot\aleph_0$. As $X$ is uncountable,
$|A|=|X|$.

Let $a\in X$. There are lines $L$ and $M$ with $L\cap M=\{a\}$ such that $L\cap A$ and $M\cap A$ are infinite. The set
$f^{-1}(L)$ is closed and contains $L\cap A$, which is infinite. So it is equal to $X$ or contains $L$, and in both
cases $f(a)\in L$. In the same way $f(a)\in M$. Hence $f(a)=a$. This holds for all $a\in X$, so $A=X$ is closed.
$\blacksquare$
