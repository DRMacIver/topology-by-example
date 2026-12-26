---
property: torsion-free-fundamental-group
value: false
when: [torsion]
status: lean
lean: TopologyByExample.CWZeroExtension.torsionFree
lean_proof: "fun h ↦ h_torsion ((TopologyByExample.CWZeroExtension.torsionFree m s o).mp h)"
---
For $Y=P,D,K$ the [fundamental group](finite.md) is finite and nontrivial.
For $Y=W$ the [group of the summand](../../../spaces/wedge-two-acyclic-icosahedral-complexes/torsion-free-fundamental-group.md)
has torsion, which passes to $\pi_1(Z)$ by the
[fundamental group isomorphism](../results/fundamental-group.md). $\blacksquare$
