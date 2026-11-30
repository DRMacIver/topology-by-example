---
value: true
status: lean
lean: TopologyByExample.NestedAngles.sigmaCompactSpace
---
Each segment $S_n$ is compact, being the image of $[0, n]$ under the continuous map
$x \mapsto (x, 1 - x/(n + 1))$. The union $Q$ of the half-lines and the axis is closed in the plane
(see the proof that [$X$ is a $G_\delta$ set](results/g-delta.md), where it is shown that $Q$ is
closed and consists of the half-lines and the axis), so its intersection with each closed disc of
radius $k \in \mathbb{N}$ about the origin is compact. So
$X = \bigcup_n S_n \cup Q$ is a union of countably many compact sets. $\blacksquare$
