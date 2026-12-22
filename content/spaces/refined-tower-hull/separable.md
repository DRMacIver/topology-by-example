---
value: true
status: lean
lean: instance
---
The natural numbers are [dense in $X$](../franklin-rajagopalan-space/results/naturals-open-dense-discrete.md) and $c$ is continuous. So every $c(x)$ lies in the closure of $\{c(n):n\in\mathbb N\}$, and $K$ is the closed convex hull of this countable set. Hence $K$ is separable, since [the closed convex hull of a countable set is separable](../../theorems/closed-convex-hull-countable-separable.md). Let $E$ be a countable dense subset of $K$. The points of $A\cup\{0\}$ are [extreme points of $K$](results/extreme-points.md). Every nonempty open subset of the convex set $K$ contains a segment with more than one point, and the inner points of a segment are not extreme. So the complement of $A\cup\{0\}$ is dense in $K$. This complement is also open, since $A\cup\{0\}$ is [closed](results/closure-of-index-points.md). So $E_0=E\setminus(A\cup\{0\})$ is dense in $K$. Every basic neighbourhood of a point of the space contains $V\setminus A$ for some nonempty open set $V$ of $K$, and $V$ meets $E_0$. So $E_0$ is dense in the space. $\blacksquare$
