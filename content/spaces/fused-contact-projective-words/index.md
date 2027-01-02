---
name: 'Fused contact topology in characteristic zero'
family: fused-contact-topologies
hypothesis: [characteristic-zero]
witness:
  K: '(AlgebraicClosure ℚ)'
witness_proofs:
  characteristic-zero: 'inferInstance'
example: 'an algebraic closure of $\mathbb Q$'
example_name: 'the fused contact topology over an algebraic closure of $\mathbb Q$'
order: 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.FusedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.FusedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.FusedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.FusedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the fused contact topology in characteristic zero'
---
## Definition

Take a [fused contact
topology](../../families/fused-contact-topologies/index.md) over a field $K$
of characteristic zero. For example, let $K$ be an algebraic closure of
$\mathbb Q$.

## Description

The homeomorphism group is
[countable](../../families/fused-contact-topologies/values/countable-group.md)
and [not
torsion](../../families/fused-contact-topologies/values/not-torsion.md). The
space is
[homogeneous](../../families/fused-contact-topologies/values/homogeneous.md)
but [not
bihomogeneous](../../families/fused-contact-topologies/values/not-bihomogeneous.md),
and it is [T₁](../../families/fused-contact-topologies/values/t1.md) but [not
Hausdorff](../../families/fused-contact-topologies/values/not-hausdorff.md).
