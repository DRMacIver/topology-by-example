---
value: false
status: lean
lean: TopologyByExample.CountableComplementExtension.not_biconnected
---
The maps $x\mapsto e^x$ and $x\mapsto -e^x$ are continuous as self-maps of
this space. Indeed, an [open set](results/open-sets.md) has the form $U\setminus C$
with $U$ Euclidean open and $C$ countable. The preimage of $U$ is Euclidean
open by ordinary continuity, and the preimage of $C$ is countable by injectivity.
As the domain is [connected](connected.md), the positive and negative rays
are connected images. They are disjoint and each contains more than one point,
which [rules out biconnectedness](../../theorems/disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
