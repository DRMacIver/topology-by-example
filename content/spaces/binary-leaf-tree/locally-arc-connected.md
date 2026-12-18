---
value: true
status: lean
lean: instance
---
Every box $B=B(x,a,b,F)$ is connected by embedded arcs.
Let $y,z\in B$ and take the least $n$ with $r_n>a$. Put
$$
c=\min\{h(y),h(z),r_n\}.
$$
Then $c>a$ and every $r_i<c$ satisfies $r_i\le a$. Hence $y$ and $z$
have the same ancestor at height $c$, obtained by retaining just the
bits at the levels $r_i<c$.

Descend from $y$ to this ancestor by varying the height linearly,
keeping each bit $y_i$ as long as the height exceeds $r_i$.
All the bits prescribed by $B$ persist, and the only possible leaf on
the path is $y$ itself. Thus the path stays in $B$.

For continuity, take any box containing a point of the path. Nearby
parameter values keep the height inside its interval, so all the bits
it prescribes are still present and unchanged. If the box excludes $y$
among its exceptional leaves, the point under consideration lies below
height one. Nearby heights then also lie below one.

The same construction descends from $z$ to the common ancestor.
Following the first path and reversing the second gives a path in $B$.
The tree is [submetrizable](submetrizable.md), hence Hausdorff.
For distinct endpoints the path
[contains an injective path between them](../../theorems/hausdorff-path-contains-arc.md),
which is [an embedding](../../theorems/injectively-path-connected-t2-implies-arc-connected.md).
$\blacksquare$
