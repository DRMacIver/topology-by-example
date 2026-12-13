---
name: Every nonempty quasi-sober hyperconnected space has a generic point
kind: implication
hypotheses: [quasi-sober, hyperconnected]
conclusion: has-generic-point
conditions: [nonempty]
cross_ids:
  pi-base: [T000594]
status: lean
lean: TopologyByExample.HasGenericPoint.of_quasi_sober
---
## Statement

Every nonempty quasi-sober hyperconnected space has a generic point.

## Proof

The whole space is nonempty, closed and irreducible, since any two nonempty
open sets intersect. By [quasi-sobriety](../properties/quasi-sober.md) it has a generic point. $\blacksquare$
