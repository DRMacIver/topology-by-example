---
name: Punctured gate space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Gate.puncture_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Gate.puncture_nontrivial}
lean:
  type: TopologyByExample.Gate.Puncture
  module: TopologyByExample.Spaces.GateSpace.Consequences
forms:
  subject: the punctured gate space
---
## Definition

Remove the apex $o$ from the [gate space](../gate-space/index.md).
The **punctured gate space** $E$ consists of the points of positive
radius, with their subspace topology.

## Description

The space is [Polish](polish.md) and
[locally path connected](locally-path-connected.md). Every map into $E$
from a [Menger space](../../theorems/punctured-gate-menger-maps.md)
or a [paracompact weakly infinite-dimensional space](../../theorems/punctured-gate-weak-dimension-maps.md)
is nullhomotopic. In particular $E$ is
[weakly contractible](weakly-contractible.md).
Its own identity map [cannot be contracted](contractible.md).

The obstruction persists arbitrarily close to $o$. The inclusion
of each [punctured radial neighbourhood](../../theorems/radial-punctured-sublevels.md)
$\{0<r<\delta\}$ into $E$ is a homotopy equivalence.
