---
name: Puncturing a level
order: 17
status: lean
lean: TopologyByExample.LiftHull.punctured_level
---
## Statement

For each point $x$ put $S_x=\{y:h(y)=h(x),\,y\ne x\}$. Then
$x\in\overline{S_x}$, but $x\notin\overline C$ for every
countable $C\subseteq S_x$.

## Proof

Every basic neighbourhood of $x$ contains all but countably many
leaves at height $h(x)$, as in the [argument for $G_\delta$ sets](gdelta.md).
Hence it meets $S_x$. A countably infinite $C\subseteq S_x$ is a
first-kind generator of level $h(x)$. Its hull is closed and all its
[descendants lie strictly higher](height.md), so its hull misses $x$.
A finite $C$ is closed by [the $T_1$ property](../t1.md).
$\blacksquare$
