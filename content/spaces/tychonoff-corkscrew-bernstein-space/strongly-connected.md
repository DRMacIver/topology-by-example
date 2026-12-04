---
value: false
status: lean
lean: TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_stronglyConnectedSpace
---
## Proof

Choose two distinct points $x, y \in X$ (such as the two ideal ends $a^-, a^+$ of the
[Tychonoff corkscrew](../tychonoff-corkscrew/index.md)), and fix a point
$q \in A \cap (\{2\} \times \mathbb{R})$, which exists because vertical lines
[meet $A$](../bernstein-connected-set/results/meets-continua.md). Then $d(q, p_0) \ge 2$ and
$d(q, p_1) \ge 1$, so $q \in A^\circ$. Define $f : B(X) \to \mathbb{R}$ by
$$
f\bigl(e(x, y; s)\bigr) = \max\bigl(0,\ \tfrac13 - d(s, q)\bigr) \quad (s \in A^\circ),
$$
and $f(z) = 0$ for all vertices and all edge points on edges other than $(x, y)$.

We check that $f$ is continuous. Let $U \subseteq \mathbb{R}$ be open. On $(x, y)$, the preimage
$f^{-1}(U)$ is open in $A^\circ$ by continuity of $s \mapsto \max(0, \tfrac13 - d(s, q))$; on every
other edge, the trace is either $A^\circ$ (if $0 \in U$) or $\emptyset$ (if $0 \notin U$). If
$0 \notin U$, then $f^{-1}(U)$ contains no vertices and is therefore open in $B(X)$. If $0 \in U$,
then $v^{-1}(f^{-1}(U)) = X$; at every vertex $z \in X$, condition (3) holds with collar radius
$\tfrac13$ (because $d(s, p_0) < \tfrac13$ implies $d(s, q) > 2 - \tfrac13 > \tfrac13$, and
$d(s, p_1) < \tfrac13$ implies $d(s, q) > 1 - \tfrac13 > \tfrac13$, so $f = 0$ on both collars),
and condition (4) holds with the open neighbourhood $X \setminus \{y\}$ when $z = x$ and
$X \setminus \{x\}$ when $z \ne x$ (since $X$ is T₁, and no internal edge of either neighbourhood
equals $(x, y)$). Hence $f$ is continuous. Because $f(v(x)) = 0 \ne \tfrac13 = f(e(x, y; q))$,
$B(X)$ is not strongly connected. $\blacksquare$
