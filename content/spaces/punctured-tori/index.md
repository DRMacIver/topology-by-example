---
name: Sum of finitely punctured tori
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.PuncturedTori.nontrivial.to_nonempty}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.PuncturedTori.nontrivial}
lean:
  type: TopologyByExample.PuncturedTori.Space
  module: TopologyByExample.Spaces.General.Bundle26
forms:
  subject: the sum of finitely punctured tori
---
## Definition

In the [torus](../torus/index.md) $T=S^1\times S^1$ fix a sequence
$z_0,z_1,\ldots$ of distinct points of $\{1\}\times S^1$.
For $n\ge 0$ put $T_n=T\setminus\{z_i:i<n\}$ with the subspace
topology. Form the [disjoint sum](../../operators/sum.md)
$$
X=\bigsqcup_{n\ge 0}T_n.
$$

## Description

This [two-manifold](topological-manifold.md) has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
The [number of punctures](results/distinguish.md) distinguishes
its connected components.
