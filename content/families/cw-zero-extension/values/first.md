---
property: trivial-first-homology
value: true
when: [acyclic]
status: lean
lean: TopologyByExample.CWZeroExtension.first
lean_proof: "(TopologyByExample.CWZeroExtension.first m s o).mpr h_acyclic"
---
The first integral homology of $X$ vanishes by [simple connectivity](connected.md).
That of $Y$ vanishes by acyclicity of
[$K$](../../../spaces/poincare-homology-sphere-minus-open-ball/acyclic.md),
[$W$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/acyclic.md)
and [$H$](../../../spaces/higman-order-complex/acyclic.md).
Apply the [direct sum formula](../results/homology.md) in degree one. $\blacksquare$
