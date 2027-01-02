---
name: 'Marked contact topology of a doubly transitive non-torsion group whose elements all have fixed points'
family: marked-contact-topologies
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
example_name: 'the marked contact topology of the projective line in characteristic zero'
order: 3
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the marked contact topology of a doubly transitive non-torsion group whose elements all have fixed points'
---
## Definition

Take a [marked contact
topology](../../families/marked-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
each element fixes a point, and some element of $G$ has infinite order.

For example, let $K$ be an algebraic closure of $\mathbb Q$, and let $G$ be
the group of [projective
permutations](../../theorems/projective-line-permutations.md) of the
projective line $X=P(K)$. The projective group [acts
sparsely](../../theorems/projective-group-escapes.md). It is [doubly
transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). The translation
$x\mapsto x+1$ has infinite order.

## Description

The space is [strongly
2-homogeneous](../../families/marked-contact-topologies/values/strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/marked-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/marked-contact-topologies/values/countable-group.md)
and [not
torsion](../../families/marked-contact-topologies/values/not-torsion.md). It
is [a topological
group](../../families/marked-contact-topologies/values/compact-open.md) in the
compact-open topology.
