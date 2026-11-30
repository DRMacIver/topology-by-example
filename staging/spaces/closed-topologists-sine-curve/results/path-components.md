---
name: The path components are the graph and the segment
status: lean
lean: TopologyByExample.ClosedTopologistsSineCurve.joined_iff
order: 2
---
## Statement

Two points of $\overline{S}$ are joined by a path in $\overline{S}$ if and only if they both
lie in $L$ or both lie in $G$. Equivalently, since $L$ is the set of points of $\overline{S}$
with first coordinate $0$: two points are joined by a path if and only if either both have
first coordinate $0$ or neither has.

## Proof

*Points of $L$, or of $G$, are joined by a path.* The segment $L$ is convex, so
[two of its points are joined by a path inside it](../../../theorems/convex-set-path-connected.md).
Two points $(a, \sin(1/a))$ and $(b, \sin(1/b))$ of $G$ are joined by the path
$t \mapsto (x_t, \sin(1/x_t))$ with $x_t = (1 - t)a + tb$, $t \in [0, 1]$, which is continuous
since $x_t$ stays in $(0, 1]$, where $x \mapsto \sin(1/x)$ is continuous.

*No path joins a point of $L$ to a point of $G$.* Let $\gamma : [0, 1] \to \overline{S}$ be a
path with $\gamma(0) \in L$, and write $\gamma(t) = (\gamma_1(t), \gamma_2(t))$. We show that
the set $A = \{t \in [0, 1] : \gamma_1(t) = 0\}$ is all of $[0, 1]$, so that
$\gamma(1) \in L$. Applied to the reversed path $t \mapsto \gamma(1 - t)$, this also shows that
a path ending in $L$ starts in $L$.

The set $A$ is closed, since $\gamma_1$ is continuous, and it contains $0$. We show that it is
open in $[0, 1]$; since $[0, 1]$ is connected, $A = [0, 1]$. Let $t \in A$. By continuity of
$\gamma$ there is $\delta > 0$ such that $|\gamma_2(s) - \gamma_2(t)| < 1$ for every
$s \in [0, 1]$ with $|s - t| < \delta$. Suppose that some such $s$ has $\gamma_1(s) = a \ne 0$.
Every point of $\overline{S}$ has nonnegative first coordinate, so $a > 0$. The function
$\sin(1/x)$ takes the value $1$ at $x = 1/(\pi/2 + 2n\pi)$ and the value $-1$ at
$x = 1/(3\pi/2 + 2n\pi)$, for every integer $n \ge 0$; for $n$ large both points lie in
$(0, a)$. Call them $x_+$ and $x_-$. By the intermediate value theorem, applied to $\gamma_1$ on
the closed interval between $t$ and $s$ (on which $\gamma_1$ goes from $0$ to $a$), there are
$u$ and $v$ in that interval with $\gamma_1(u) = x_+$ and $\gamma_1(v) = x_-$. The points
$\gamma(u)$ and $\gamma(v)$ of $\overline{S}$ have positive first coordinate, so they lie in
$G$, and $\gamma_2(u) = 1$, $\gamma_2(v) = -1$. Both $u$ and $v$ are within $\delta$ of $t$, so
$$2 = |\gamma_2(u) - \gamma_2(v)| \le |\gamma_2(u) - \gamma_2(t)| + |\gamma_2(t) - \gamma_2(v)| < 2,$$
a contradiction. So every $s \in [0, 1]$ with $|s - t| < \delta$ lies in $A$, and $A$ is open.
$\blacksquare$
