---
name: The plane minus a point is path connected
status: lean
lean: TopologyByExample.Plane.isPathConnected_compl_singleton
order: 1
---
## Statement

For every point $p \in \mathbb{R}^2$, the set $\mathbb{R}^2 \setminus \{p\}$ is
nonempty and any two of its points are joined by a path in
$\mathbb{R}^2 \setminus \{p\}$.

## Proof

The set contains $p + (1, 0)$, so it is nonempty. For $u, v \in \mathbb{R}^2$
write $[u, v]$ for the segment $\{(1 - t)u + tv : t \in [0, 1]\}$; the map
$t \mapsto (1 - t)u + tv$ is a path from $u$ to $v$ with image $[u, v]$.

Let $q, r \in \mathbb{R}^2 \setminus \{p\}$. If $p \notin [q, r]$, the segment
gives a path from $q$ to $r$ avoiding $p$. Otherwise $q$, $r$ and $p$ lie on one
line $L$. Choose a point $s \notin L$. The segment $[q, s]$ meets $L$ only in $q$,
since a line meeting $L$ in two points is $L$, and $s \notin L$; so $p \notin [q, s]$.
In the same way $p \notin [s, r]$. Following the segment from $q$ to $s$ and then
the one from $s$ to $r$ gives a path from $q$ to $r$ avoiding $p$.
$\blacksquare$
