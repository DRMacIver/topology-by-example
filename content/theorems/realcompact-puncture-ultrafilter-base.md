---
name: 'A countable family converging to a point with realcompact complement'
kind: general
concerns:
  properties: [t2, realcompact]
status: lean
lean: TopologyByExample.Alpha.base_of_realcompact_puncture
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md), $x\in X$ and
$Y=X\setminus\{x\}$ [realcompact](../properties/realcompact.md).
Let $p$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
converging to $x$ and suppose some $V\in p$ is covered by a finite
subfamily of each open cover of $X$.

There is a decreasing sequence $B_n\in p$ such that every
neighbourhood of $x$ contains some $B_n$.

## Proof

If $\{x\}\in p$, take $B_n=\{x\}$. Otherwise $Y\in p$ and the
restriction $q$ of $p$ to $Y$ has no limit in $Y$, by uniqueness of
limits in $X$.

Suppose each continuous real function $f$ on $Y$ is bounded on
some member of $q$. The image ultrafilter under $f$ then contains
a compact interval and so has a limit in $\mathbb R$. Taking these
limits in all coordinates, the image of $q$ under the
[evaluation embedding](realcompact-evaluation-criterion.md)
converges in $\mathbb R^{C(Y,\mathbb R)}$. Its limit belongs to the
closed image of $Y$, giving a limit of $q$ in $Y$, a contradiction.

Thus some continuous $f$ has $U_n=\{y\in Y:|f(y)|<n\}\notin p$
for every $n$. These increasing sets cover $Y$ and are open in $X$
since $Y$ is open. Put $B_n=V\setminus U_n$, which belongs to $p$.
For any open neighbourhood $W$ of $x$, the sets $W\cup U_n$ cover
$X$. Finitely many cover $V$, so one of them covers $V$. This
gives $B_n\subseteq W$ as required. $\blacksquare$
