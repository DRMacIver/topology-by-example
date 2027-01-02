---
name: 'Escaping contact topology of a transitive torsion group not interchanging some two points'
family: escaping-contact-topologies
hypothesis: [periodic, not-interchanging, fixing]
hypothesis_phrase: '$G$ does not interchange some two points, each element fixes a point, and every element of $G$ has finite order'
witness:
  G: '(TopologyByExample.FinitaryWords.G × TopologyByExample.ProjectiveAction.projective TopologyByExample.TorsionAction.F)'
  X: '(TopologyByExample.ProjectiveProduct TopologyByExample.FinitaryWords.Word TopologyByExample.TorsionAction.F)'
witness_proofs:
  periodic: '(TopologyByExample.ProjectiveProduct.periodic TopologyByExample.FinitaryWords.periodic TopologyByExample.TorsionAction.projective_period)'
  not-interchanging: '(TopologyByExample.ProjectiveProduct.no_swap TopologyByExample.FinitaryWords.unswappable)'
  fixing: '(TopologyByExample.ProjectiveProduct.fixed TopologyByExample.FinitaryWords.fixed)'
example: 'finitary permutations of words paired with projective permutations over the algebraic closure of the field with three elements'
example_name: 'the escaping contact topology of the product of words and a projective line in characteristic three'
order: 8
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.EscapingContact.infinite, lean_proof: "TopologyByExample.ContactRigid.EscapingContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
forms:
  subject: 'the escaping contact topology of a transitive torsion group not interchanging some two points'
---
## Definition

Take an [escaping contact
topology](../../families/escaping-contact-topologies/index.md) of an action of
$G$ on $X$ in which some two points are not interchanged by any element of
$G$, each element fixes a point, and every element of $G$ has finite order.

For example, let $H$ be the group of finitary permutations of
$\mathbb N\times\mathbb N$, acting on the set $W$ of
[words](../../theorems/finitary-permutations-words.md), and let $K$ be an
algebraic closure of the field with three elements. Let $G$ be the product of
$H$ and the group of [projective
permutations](../../theorems/projective-line-permutations.md) of the
projective line $P(K)$, acting coordinatewise on $X=W\times P(K)$. The group
$H$ [acts sparsely](../../theorems/finitary-permutations-sparse.md) on $W$, so
this is a [sparse action that
escapes](../../theorems/product-with-projective-line-escapes.md). Some two
words [are not interchanged by any element of
$H$](../../theorems/finitary-permutations-words.md). Two points with these
first coordinates are not interchanged by any element of $G$. Each element of
$H$ [fixes a word](../../theorems/finitary-permutations-words.md), and each
projective permutation [fixes a
point](../../theorems/projective-line-permutations.md). Elements of $H$ have
[finite order](../../theorems/finitary-permutations-words.md), as do
[projective permutations](../../theorems/periodic-projective-permutations.md),
and a common multiple of two orders serves for a pair.

## Description

The space is
[homogeneous](../../families/escaping-contact-topologies/values/homogeneous.md)
but [not
bihomogeneous](../../families/escaping-contact-topologies/values/not-bihomogeneous.md),
and every homeomorphism [has a fixed
point](../../families/escaping-contact-topologies/values/fixed-point.md). The
homeomorphism group is
[countable](../../families/escaping-contact-topologies/values/countable-group.md)
and [torsion](../../families/escaping-contact-topologies/values/torsion.md).
It is [not a topological
group](../../families/escaping-contact-topologies/values/compact-open.md) in
the compact-open topology.
