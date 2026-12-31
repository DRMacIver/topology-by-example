---
name: An open and closed map onto the interval with arc fibres
status: lean
lean: TopologyByExample.SquareFlaps.open_arc_projection
order: 1
---
## Statement

The projection $p:X \to I$ is a continuous surjection, both open and closed.
For every $t \in I$ the fibre $p^{-1}(\{t\})$ is homeomorphic to $I$.

## Proof

*Continuity, surjectivity and closedness.* The map is a coordinate projection
restricted to $X$ and takes the top edge $E$ onto $I$. Each closed subset of
$X$ is [compact](../compact.md), so its image is compact and hence closed in $I$.

*Openness.* Let $U$ be open in $X$ and take $x \in U$.
Choose a [continuous section](sections.md) $s:I \to X$ with $s(p(x)) = x$.
Then $s^{-1}(U)$ is an open neighbourhood of $p(x)$ contained in $p(U)$
since $p(s(u)) = u$ for every $u$. Thus $p(U)$ is open.

*Fibres.* Fix $t \in I$. Traverse the flap towards the top edge and then
continue down the square. This gives the continuous map
$$
[-h(t),1] \longrightarrow p^{-1}(\{t\}), \qquad
r \longmapsto \bigl(t,|r|,t\max\{-r,0\}\bigr).
$$
Nonnegative parameters give the whole segment in $A$. If $h(t) > 0$, then
$t > 0$ and negative parameters give precisely the part of the fibre with
$z > 0$. In either part $y = |r|$ determines the parameter once its sign is
known. Thus the map is a continuous bijection from a compact interval to a
Hausdorff space. It is a homeomorphism, and the interval is affinely
homeomorphic to $I$. $\blacksquare$
