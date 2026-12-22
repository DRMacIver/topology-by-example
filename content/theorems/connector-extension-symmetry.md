---
name: The homeomorphism group of a connector extension
kind: transfer
operator: connector-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.rigid, arg1.rigid]
  - [~arg1.t1, ~arg1.rigid, result.rigid]
  - [~arg1.t1, ~result.finite-homeomorphism-group, arg1.finite-homeomorphism-group]
  - [~arg1.t1, ~arg1.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.t1, ~result.countable-homeomorphism-group, arg1.countable-homeomorphism-group]
  - [~arg1.t1, ~arg1.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.t1, ~result.abelian-homeomorphism-group, arg1.abelian-homeomorphism-group]
  - [~arg1.t1, ~arg1.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.ConnectorExtension.symmetry
lean_proof: >-
  ⟨fun _ h ↦ TopologyByExample.ConnectorExtension.rigid_iff.mp h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.rigid_iff.mpr h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.finite_iff.mp h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.finite_iff.mpr h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.countable_iff.mp h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.countable_iff.mpr h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.abelian_iff.mp h,
   fun _ h ↦ TopologyByExample.ConnectorExtension.abelian_iff.mpr h⟩
---
## Statement

For a [$T_1$ space](../properties/t1.md) $X$ with at least two points,
lifting induces an isomorphism of abstract groups
$$
\operatorname{Homeo}(X)\cong\operatorname{Homeo}(J(X)),
$$
where $J(X)$ is the [connector extension](../operators/connector-extension.md).
Consequently the two spaces agree on [rigidity](../properties/rigid.md)
and on whether their homeomorphism groups are
[finite](../properties/finite-homeomorphism-group.md),
[countable](../properties/countable-homeomorphism-group.md) or
[abelian](../properties/abelian-homeomorphism-group.md).

## Proof

Lifting sends a homeomorphism $f$ of $X$ to the permutation that acts by
$f$ on each of the three indexed copies and fixes the two common points.
It preserves composition and is injective by restriction to the original
copy of $X$. The [description of all lifts](connector-extension-torsion.md)
gives surjectivity. $\blacksquare$
