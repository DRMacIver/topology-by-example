---
property: torsion-free-homology
value: true
when: [no-torsion-factor]
status: lean
lean: TopologyByExample.CWProducts.homology
lean_proof: "(TopologyByExample.CWProducts.homology m).mpr h_no_torsion_factor"
---
The product has the form $A\times M$ with $M$ a sphere or $P$. Since $A$ is
acyclic, the integral Künneth formula gives the homology of $M$, free abelian
in each degree. Use the [deformation retraction](../index.md). $\blacksquare$
