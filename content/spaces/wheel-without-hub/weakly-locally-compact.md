---
value: false
status: lean
lean: TopologyByExample.WheelWithoutHub.not_weaklyLocallyCompactSpace
---
Suppose a rim point $v$ ($|v| = 1$) has a compact neighbourhood $K$ in $X$.
Because open radial intervals contain no rim point, every neighbourhood of
$v$ in $X$ contains a Euclidean open neighbourhood of $v$ relative to $X$.
Consequently, for some radius $0 < r < 1$, the intersection of $K$ with the
interior circle $C_r = \{z \in X : |z| = r\}$ contains a nonempty Euclidean
open arc and is therefore infinite.

On the other hand, $C_r$ is closed in $X$ (since $z \mapsto |z|$ is
continuous) and discrete in $X$ (each point $z \in C_r$ is isolated in $C_r$
by the open radial interval $\{s(z/r) : 0 < s < 1\}$). Hence $K \cap C_r$ is
a closed subset of the compact set $K$ and is also discrete, so it must be
finite, a contradiction. $\blacksquare$
