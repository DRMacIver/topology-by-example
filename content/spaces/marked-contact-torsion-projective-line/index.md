---
name: 'Marked contact topology of a doubly transitive torsion group whose elements all have fixed points'
family: marked-contact-topologies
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
example_name: 'the marked contact topology of the projective line in characteristic three'
order: 4
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the marked contact topology of a doubly transitive torsion group whose elements all have fixed points'
---
## Definition

Take a [marked contact
topology](../../families/marked-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
each element fixes a point, and every element of $G$ has finite order.

For example, let $K$ be an algebraic closure of the field with three elements,
and let $G$ be the group of [projective
permutations](../../theorems/projective-line-permutations.md) of the
projective line $X=P(K)$. The projective group [acts
sparsely](../../theorems/projective-group-escapes.md). It is [doubly
transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). Each element has
[finite order](../../theorems/periodic-projective-permutations.md).

## Description

The space is [strongly
2-homogeneous](../../families/marked-contact-topologies/values/strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/marked-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/marked-contact-topologies/values/countable-group.md)
and [torsion](../../families/marked-contact-topologies/values/torsion.md). It
is [a topological
group](../../families/marked-contact-topologies/values/compact-open.md) in the
compact-open topology.
