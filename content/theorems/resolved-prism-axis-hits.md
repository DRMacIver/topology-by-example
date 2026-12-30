---
name: 'Ordinary positions can map to only countably many sites'
kind: general
concerns:
  properties: [second-countable, countable-network]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.countable_hits
---
## Statement

Let $A_D,A_E$ be [midpoint axes](resolved-prism-axis-fixed.md)
and suppose $E$ satisfies the [Luzin condition](luzin-resolution-sites.md).
For a continuous map $f:A_D\to A_E$ there are only countably many
$y\in E$ such that $f(p_t)=p_y$ for some $t\notin D$.

Also, if $D\subseteq L$, the position-preserving bijection
$A_L\to A_D$ is continuous.

## Proof

The subspace of $A_D$ at ordinary positions is second countable,
since it has the usual topology of a subset of the line.
Restrict $f$ to this subspace and include $A_E$ in its resolved
prism. The image of a [second countable space](resolved-prism-second-countable-images.md)
meets only countably many exceptional fibres.

For the position-preserving map, simply forget the coordinates
indexed by $L\setminus D$. All retained coordinates agree, including
the zero used on a free fibre.
$\blacksquare$
