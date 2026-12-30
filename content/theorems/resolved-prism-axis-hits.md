---
name: 'Ordinary positions can map to only countably many sites'
kind: general
concerns:
  properties: [second-countable, countable-network]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.countable_hits
---
## Statement

For any $D\subseteq(-1,1)$ let $A_D$ be the set of points $p_t$ of the
[midpoint section](resolved-prism-midpoint-section.md) $M_D$ above
$(t,0,0)$ for $-1\le t\le1$. Suppose $E\subseteq(-1,1)$ satisfies the
[Luzin condition](luzin-resolution-sites.md).
For a continuous map $f:A_D\to A_E$ there are only countably many
$y\in E$ such that $f(p_t)=p_y$ for some $t\notin D$.

## Proof

The subspace $\{p_t:t\notin D\}$ of $A_D$ is second countable,
since it has the usual topology of a subset of the line.
Restrict $f$ to this subspace and include $A_E$ in its resolved
prism. The image of a [second countable space](resolved-prism-second-countable-images.md)
meets only countably many exceptional fibres. $\blacksquare$

If $D\subseteq L\subseteq(-1,1)$, the bijection $A_L\to A_D$ preserving
the position $t$ is continuous. It forgets the coordinates indexed by
$L\setminus D$, and all retained coordinates agree, including the zero
at the midpoint of each exceptional fibre.
