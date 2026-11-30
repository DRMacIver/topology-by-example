---
value: true
status: lean
lean: TopologyByExample.WarsawCircle.pathPreconnectedSpace
---
We show that every point of $W$ is joined by a path in $W$ to the point $q = (1, \sin 1)$; then
any two points are joined through $q$. The point $q$ lies in $G$, and in the segment
$\{1\} \times [-2, \sin 1]$ of $A$, since $\sin 1 \ge -1 > -2$.

*Points of $G$.* Two points $(a, \sin(1/a))$ and $(b, \sin(1/b))$ of $G$ are joined by the
path $t \mapsto (x_t, \sin(1/x_t))$ with $x_t = (1 - t)a + tb$, $t \in [0, 1]$, which is
continuous since $x_t$ stays in $(0, 1]$, where $x \mapsto \sin(1/x)$ is continuous. So every
point of $G$ is joined to $q$.

*Points of $A$.* The three segments of $A$ are convex, so
[two points of any one of them are joined by a path inside it](../../theorems/convex-set-path-connected.md).
The vertical segment $\{0\} \times [-2, 1]$ and the bottom segment $[0, 1] \times \{-2\}$ meet
at $(0, -2)$; the bottom segment and the segment $\{1\} \times [-2, \sin 1]$ meet at $(1, -2)$.
So a point of $A$ is joined to $q$ by following at most three such paths: along its own
segment to the next corner, and so on, ending with the path inside
$\{1\} \times [-2, \sin 1]$ to $q$. $\blacksquare$
