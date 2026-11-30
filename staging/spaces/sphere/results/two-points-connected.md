---
name: Removing two points leaves it connected
status: lean
lean: TopologyByExample.Sphere.isPreconnected_compl_pair
order: 2
---
## Statement

For any points $x, y \in S^2$, the subspace $S^2 \setminus \{x, y\}$ is connected
(the points may coincide).

## Proof

Let $h$ be a homeomorphism of $S^2 \setminus \{x\}$ onto $\mathbb{R}^2$
(stereographic projection from $x$). If $y = x$, then $S^2 \setminus \{x, y\}$ is
the image of $\mathbb{R}^2$ under $h^{-1}$, which is path connected. Otherwise
$S^2 \setminus \{x, y\}$ is the image under $h^{-1}$ of $\mathbb{R}^2 \setminus \{w\}$,
where $w = h(y)$. We show that $\mathbb{R}^2 \setminus \{w\}$ is path connected. Let
$a, b$ be points of it. If $w$ is not on the segment $[a, b]$, that segment is a path
from $a$ to $b$ avoiding $w$. Otherwise $w$ lies on the line through $a$ and $b$
(take any line through $a$ and $w$ if $a = b$). Choose $c$ off that line. The
segments $[a, c]$ and $[c, b]$ meet the line only at $a$ and at $b$, so they avoid
$w$, and together they form a path from $a$ to $b$. So
$\mathbb{R}^2 \setminus \{w\}$ is path connected, its image under the continuous map
$h^{-1}$ is path connected, and a path connected set is connected. $\blacksquare$
