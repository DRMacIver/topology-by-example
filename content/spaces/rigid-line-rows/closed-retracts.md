---
value: true
status: lean
lean: TopologyByExample.RigidLineRows.closedRetracts
---
Let $f:X\to X$ be a continuous map with image $A$ that fixes the points of $A$. We show that $A$ is closed.

*Limits of isolated points.* Let $T\subseteq A\cap D$ be an infinite set that converges to $x$, and suppose that
$T\cup\{x\}$ is closed. Then $T=f(T)$ converges to $f(x)$. So $f(x)$ is not isolated and hence not in $T$. If $f(x)\ne
x$, then the complement of $T\cup\{x\}$ is an open set containing $f(x)$ and missing $T$, a contradiction. So $f(x)=x$
and $x\in A$.

By the [definition of the space](index.md), if $a\in J\setminus A$, then $A$ contains only finitely many points of the
rows of $a$, and if $\infty_i\notin A$, then $A$ meets only finitely many rows of index $i$. It remains to show that
$A\cap J$ is closed in $J$.

*The image of $J$.* The space $J$ is [hyperconnected](../rigid-line-space/hyperconnected.md). So any two nonempty open
subsets of the subspace $f(J)$ intersect. If $f(J)$ contains a point $d\in D$, then $f(J)=\{d\}$, since $\{d\}$ and
$X\setminus\{d\}$ are disjoint open sets. If $f(J)$ contains no point of $D$ but contains $\infty_i$, then
$f(J)=\{\infty_i\}$, since the open sets $D\cup\{\infty_i\}$ and $X\setminus\{\infty_i\}$ have no common point in
$f(J)$. Otherwise $f(J)\subseteq J$. Note that $A\cap J\subseteq f(J)$, as $f$ fixes the points of $A$.

If $f(J)$ consists of one point, then $A\cap J$ has at most one point, and it is closed in $J$. If $f(J)\subseteq J$,
then $f$ restricts to a continuous map $J\to J$ with image $A\cap J$ that fixes the points of $A\cap J$. As [all
retracts of $J$ are closed](../rigid-line-space/closed-retracts.md), $A\cap J$ is closed in $J$. $\blacksquare$
