---
name: A finite dense subset suffices for quasi-H-closedness
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.of_finite_dense
---
## Statement

Every space with a finite dense subset is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

From an open cover choose one member containing each point of a finite dense subset.
These finitely many sets have dense union, as required by the
[dense union criterion](quasi-h-closed-dense-union.md). $\blacksquare$
