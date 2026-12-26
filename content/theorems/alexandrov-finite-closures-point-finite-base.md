---
name: 'Finite singleton closures give a point-finite base'
kind: general
concerns:
  properties: [point-finite-base, alexandrov]
status: lean
lean: TopologyByExample.HasPointFiniteBase.of_finite_closure
---
## Statement

An [Alexandrov space](../properties/alexandrov.md) in which each
singleton has finite closure has a
[point-finite base](../properties/point-finite-base.md).

## Proof

Use the least open neighbourhoods $U_y$ as the base. Then
$x\in U_y$ exactly when $y\in\overline{\{x\}}$. Only finitely
many $y$ can occur for a fixed $x$. $\blacksquare$
