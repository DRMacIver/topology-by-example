---
name: 'Fused contact topology when all projective permutations have finite order'
family: fused-contact-topologies
hypothesis: [periodic]
witness:
  K: 'TopologyByExample.TorsionAction.F'
witness_proofs:
  periodic: 'TopologyByExample.TorsionAction.projective_period'
example: 'an algebraic closure of the field with three elements'
example_name: 'the fused contact topology over an algebraic closure of the field with three elements'
order: 2
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.FusedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.FusedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.FusedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.FusedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the fused contact topology when all projective permutations have finite order'
---
## Definition

Take a [fused contact
topology](../../families/fused-contact-topologies/index.md) over a field $K$
such that every projective permutation over $K$ has finite order. For example,
let $K$ be an algebraic closure of the field with three elements. Projective
permutations over this field have [finite
order](../../theorems/periodic-projective-permutations.md).

## Description

The homeomorphism group is
[countable](../../families/fused-contact-topologies/values/countable-group.md)
and [torsion](../../families/fused-contact-topologies/values/torsion.md). The
space is
[homogeneous](../../families/fused-contact-topologies/values/homogeneous.md)
but [not
bihomogeneous](../../families/fused-contact-topologies/values/not-bihomogeneous.md),
and it is [T₁](../../families/fused-contact-topologies/values/t1.md) but [not
Hausdorff](../../families/fused-contact-topologies/values/not-hausdorff.md).
