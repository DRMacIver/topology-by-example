---
name: 'Escaping contact topology of a doubly transitive torsion group whose elements all have fixed points'
family: escaping-contact-topologies
hypothesis: [periodic, doubly-transitive, fixing]
hypothesis_phrase: '$G$ is doubly transitive, each element fixes a point, and every element of $G$ has finite order'
witness:
  G: '(TopologyByExample.ProjectiveAction.projective TopologyByExample.TorsionAction.F)'
  X: '(Option TopologyByExample.TorsionAction.F)'
witness_proofs:
  periodic: 'TopologyByExample.TorsionAction.projective_period'
  doubly-transitive: 'TopologyByExample.ProjectiveAction.two'
  fixing: 'TopologyByExample.ProjectiveAction.fixed'
example: 'the projective group of the line over the algebraic closure of the field with three elements'
example_name: 'the escaping contact topology of the projective line in characteristic three'
order: 4
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the escaping contact topology of a doubly transitive torsion group whose elements all have fixed points'
---
## Definition

Take an [escaping contact
topology](../../families/escaping-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
each element fixes a point, and every element of $G$ has finite order.

For example, let $K$ be an algebraic closure of the field with three elements,
and let $G$ be the group of [projective
permutations](../../theorems/projective-line-permutations.md) of the
projective line $X=P(K)$. The projective group [acts sparsely and
escapes](../../theorems/projective-group-escapes.md). It is [doubly
transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). Each element has
[finite order](../../theorems/periodic-projective-permutations.md).

## Description

The space is [strongly
2-homogeneous](../../families/escaping-contact-topologies/values/strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/escaping-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/escaping-contact-topologies/values/countable-group.md)
and [torsion](../../families/escaping-contact-topologies/values/torsion.md).
It is [not a topological
group](../../families/escaping-contact-topologies/values/compact-open.md) in
the compact-open topology. For the projective group of $P(K)$, composition of
homeomorphisms is [discontinuous in this
topology](../../families/escaping-contact-topologies/results/projective-composition.md).
