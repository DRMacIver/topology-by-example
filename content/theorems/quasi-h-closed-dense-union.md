---
name: The dense union criterion for quasi-H-closedness
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.iff_dense
---
## Statement

A space $X$ is [quasi-H-closed](../properties/quasi-h-closed.md) if and only if
every open cover has a finite subfamily with dense union.

## Proof

*From closures to density.* If the closures of the selected sets cover $X$,
so does the closure of their union.

*From density to closures.* For a finite selection the closure of its union equals
the union of the closures. If the union is dense, these closures cover $X$. $\blacksquare$
