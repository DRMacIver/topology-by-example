---
value: true
status: lean
lean: instance
---
We show that every ball $B(c, r)$ with $r > 0$ is path connected; these balls form a base. On a line through the
origin the metric is the Euclidean one, so for radially aligned points $a, b$ the segment
$t \mapsto a + t(b - a)$, $0 \le t \le 1$, is a path, along which $d$ is the Euclidean distance.

Let $y \in B(c, r)$. If $c$ and $y$ are radially aligned, every point $z$ of the segment from $c$
to $y$ is radially aligned with $c$ and $d(c, z) = \|c - z\| \le \|c - y\| = d(c, y) < r$, so the
segment stays in the ball. Otherwise $\|c\| + \|y\| = d(c, y) < r$. Every point $tc$ of the
segment from $c$ to $0$ has $d(c, tc) = (1 - t)\|c\| < r$, and every point $ty$ of the segment
from $0$ to $y$ has $d(c, ty) \le \|c\| + t \|y\| < r$; so $c$ is joined to $y$ through the origin
inside the ball. $\blacksquare$
