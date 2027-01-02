---
name: 'Marked contact topology of a non-torsion group interchanging any two points but not doubly transitive'
family: marked-contact-topologies
hypothesis: [infinite-order, interchanging, not-doubly-transitive, fixing]
hypothesis_phrase: '$G$ interchanges any two points, is not doubly transitive, each element fixes a point, and some element of $G$ has infinite order'
witness:
  G: '(TopologyByExample.ProjectiveAction.projective (AlgebraicClosure ℚ) × TopologyByExample.ProjectiveAction.projective (AlgebraicClosure ℚ))'
  X: '(TopologyByExample.ProjectiveProduct (Option (AlgebraicClosure ℚ)) (AlgebraicClosure ℚ))'
witness_proofs:
  infinite-order: '(TopologyByExample.ProjectiveProduct.infinite_order _ _)'
  interchanging: '(TopologyByExample.ProjectiveProduct.swap TopologyByExample.ProjectiveProduct.line_swap)'
  not-doubly-transitive: 'TopologyByExample.ProjectiveProduct.not_two'
  fixing: '(TopologyByExample.ProjectiveProduct.fixed TopologyByExample.ProjectiveAction.fixed)'
example: 'pairs of projective permutations over the algebraic closure of $\mathbb Q$'
example_name: 'the marked contact topology of the projective square in characteristic zero'
order: 5
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
forms:
  subject: 'the marked contact topology of a non-torsion group interchanging any two points but not doubly transitive'
---
## Definition

Take a [marked contact
topology](../../families/marked-contact-topologies/index.md) of an action of
$G$ on $X$ in which any two points are interchanged by an element of $G$, each
element fixes a point, $G$ is not transitive on ordered pairs of distinct
points, and some element of $G$ has infinite order.

For example, let $K$ be an algebraic closure of $\mathbb Q$, and let pairs of
[projective permutations](../../theorems/projective-line-permutations.md) act
coordinatewise on $X=P(K)\times P(K)$, where $P(K)$ is the projective line.
The projective group [acts
sparsely](../../theorems/projective-group-escapes.md) on $P(K)$, so this is a
[sparse action](../../theorems/product-with-projective-line-escapes.md). The
projective group is [doubly transitive, and each of its elements fixes a
point](../../theorems/projective-line-permutations.md). So any two points of
the square can be interchanged, one coordinate at a time, and each element of
$G$ fixes a point of the square. But $G$ preserves equality of first
coordinates, so it is not transitive on ordered pairs of distinct points. The
translation $x\mapsto x+1$ of one coordinate has infinite order.

## Description

The space is
[bihomogeneous](../../families/marked-contact-topologies/values/bihomogeneous.md)
but not [strongly
2-homogeneous](../../families/marked-contact-topologies/values/not-strongly-two.md),
and every homeomorphism [has a fixed
point](../../families/marked-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/marked-contact-topologies/values/countable-group.md)
and [not
torsion](../../families/marked-contact-topologies/values/not-torsion.md). It
is [a topological
group](../../families/marked-contact-topologies/values/compact-open.md) in the
compact-open topology.
