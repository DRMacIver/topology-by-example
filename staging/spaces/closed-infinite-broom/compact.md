---
value: true
status: lean
lean: TopologyByExample.ClosedInfiniteBroom.instCompactSpace
---
The set $T$ is compact: it consists of $0$ and the terms of the sequence $(1/(n + 1))$, which
converges to $0$, so an open set containing $0$ contains all but finitely many points of $T$. So
$[0, 1] \times T$ is compact, as a product of compact spaces, and $C$ is its image under the
continuous map $(t, s) \mapsto (t, ts)$; by the theorem that
[continuous images of compact spaces are compact](../../theorems/continuous-image-compact.md), $C$
is compact. $\blacksquare$
