---
property: baire
value: true
status: lean
lean: TopologyByExample.LineWithOrigins.baireSpace
---
If $I$ is empty, so is the space, and the empty space is a Baire space. Otherwise fix
$i \in I$ and let $U$ be the set of points other than the origins $0_j$, $j \ne i$. By
[the description of this set](../results/removing-all-but-one-origin.md), $U$ is open and
homeomorphic to the [real line](../../../spaces/real-line/index.md), which is a Baire space, since
[completely metrizable spaces are Baire spaces](../../../theorems/completely-metrizable-implies-baire.md).
It is dense: every neighbourhood of an origin $0_j$ contains a set
$\{0_j\} \cup \{x : 0 < |x| < \varepsilon\}$, which meets $U$. So the space is a Baire space,
since [a space with a dense open Baire subspace is a Baire space](../../../theorems/baire-dense-open-subspace.md).
$\blacksquare$
