---
name: Retracts of countably metacompact spaces are countably metacompact
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_retract
concerns:
  properties: [countably-metacompact]
---
## Statement

Suppose $s:Y\to X$ and $r:X\to Y$ are continuous maps with
$r\circ s=\mathrm{id}_Y$. If $X$ is [countably metacompact](../properties/countably-metacompact.md),
then $Y$ is countably metacompact.

## Proof

For a countable open cover of $Y$, its preimages under $r$ form a countable
open cover of $X$. Countable metacompactness thus gives a point-finite open
refinement. Taking preimages under $s$ gives a point-finite open refinement of
the original cover by the [same argument as for metacompactness](retract-metacompact.md).
$\blacksquare$
