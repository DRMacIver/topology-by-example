---
name: 'Escaping contact topology of a torsion group interchanging any two points but not doubly transitive'
family: escaping-contact-topologies
hypothesis: [periodic, interchanging, not-doubly-transitive, fixing]
hypothesis_phrase: '$G$ interchanges any two points, is not doubly transitive, each element fixes a point, and every element of $G$ has finite order'
witness:
  G: '(TopologyByExample.ProjectiveAction.projective TopologyByExample.TorsionAction.F × TopologyByExample.ProjectiveAction.projective TopologyByExample.TorsionAction.F)'
  X: '(TopologyByExample.ProjectiveProduct (Option TopologyByExample.TorsionAction.F) TopologyByExample.TorsionAction.F)'
witness_proofs:
  periodic: '(TopologyByExample.ProjectiveProduct.periodic TopologyByExample.TorsionAction.projective_period TopologyByExample.TorsionAction.projective_period)'
  interchanging: '(TopologyByExample.ProjectiveProduct.swap TopologyByExample.ProjectiveProduct.line_swap)'
  not-doubly-transitive: 'TopologyByExample.ProjectiveProduct.not_two'
  fixing: '(TopologyByExample.ProjectiveProduct.fixed TopologyByExample.ProjectiveAction.fixed)'
example: 'pairs of projective permutations over the algebraic closure of the field with three elements'
example_name: 'the escaping contact topology of the projective square in characteristic three'
order: 6
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
forms:
  subject: 'the escaping contact topology of a torsion group interchanging any two points but not doubly transitive'
---
## Definition

Take an [escaping contact
topology](../../families/escaping-contact-topologies/index.md) of an action of
$G$ on $X$ in which any two points are interchanged by an element of $G$, each
element fixes a point, $G$ is not transitive on ordered pairs of distinct
points, and every element of $G$ has finite order.

For example, let $K$ be an algebraic closure of the field with three elements,
and let pairs of [projective
permutations](../../theorems/projective-line-permutations.md) act
coordinatewise on $X=P(K)\times P(K)$, where $P(K)$ is the projective line.
The projective group [acts
sparsely](../../theorems/projective-group-escapes.md) on $P(K)$, so this is a
[sparse action that
escapes](../../theorems/product-with-projective-line-escapes.md). The
projective group is [doubly transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). So any two points of
the square can be interchanged, one coordinate at a time, and each element of
$G$ fixes a point of the square. But $G$ preserves equality of first
coordinates, so it is not transitive on ordered pairs of distinct points.
Projective permutations have [finite
order](../../theorems/periodic-projective-permutations.md), and a common
multiple of two orders serves for a pair.

## Description

The space is
[bihomogeneous](../../families/escaping-contact-topologies/values/bihomogeneous.md)
but not [strongly
2-homogeneous](../../families/escaping-contact-topologies/values/not-strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/escaping-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/escaping-contact-topologies/values/countable-group.md)
and [torsion](../../families/escaping-contact-topologies/values/torsion.md).
It is [not a topological
group](../../families/escaping-contact-topologies/values/compact-open.md) in
the compact-open topology.
