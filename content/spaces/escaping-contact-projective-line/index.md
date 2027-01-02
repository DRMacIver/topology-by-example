---
name: 'Escaping contact topology of a doubly transitive non-torsion group whose elements all have fixed points'
family: escaping-contact-topologies
hypothesis: [infinite-order, doubly-transitive, fixing]
hypothesis_phrase: '$G$ is doubly transitive, each element fixes a point, and some element of $G$ has infinite order'
witness:
  G: '(TopologyByExample.ProjectiveAction.projective (AlgebraicClosure ℚ))'
  X: '(Option (AlgebraicClosure ℚ))'
witness_proofs:
  infinite-order: 'TopologyByExample.ProjectiveAction.infinite_order'
  doubly-transitive: 'TopologyByExample.ProjectiveAction.two'
  fixing: 'TopologyByExample.ProjectiveAction.fixed'
example: 'the projective group of the line over the algebraic closure of $\mathbb Q$'
example_name: 'the escaping contact topology of the projective line in characteristic zero'
order: 3
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the escaping contact topology of a doubly transitive non-torsion group whose elements all have fixed points'
---
## Definition

Take an [escaping contact
topology](../../families/escaping-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
each element fixes a point, and some element of $G$ has infinite order.

For example, let $K$ be an algebraic closure of $\mathbb Q$, and let $G$ be
the group of [projective
permutations](../../theorems/projective-line-permutations.md) of the
projective line $X=P(K)$. The projective group [acts sparsely and
escapes](../../theorems/projective-group-escapes.md). It is [doubly
transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). The translation
$x\mapsto x+1$ has infinite order.

## Description

The space is [strongly
2-homogeneous](../../families/escaping-contact-topologies/values/strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/escaping-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/escaping-contact-topologies/values/countable-group.md)
and [not
torsion](../../families/escaping-contact-topologies/values/not-torsion.md). It
is [not a topological
group](../../families/escaping-contact-topologies/values/compact-open.md) in
the compact-open topology. For the projective group of $P(K)$, composition of
homeomorphisms is [discontinuous in this
topology](../../families/escaping-contact-topologies/results/projective-composition.md).
