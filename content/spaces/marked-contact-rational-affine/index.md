---
name: 'Marked contact topology of a doubly transitive non-torsion group with a fixed-point-free element'
family: marked-contact-topologies
hypothesis: [infinite-order, doubly-transitive, free]
hypothesis_phrase: '$G$ is doubly transitive, some element moves every point, and some element of $G$ has infinite order'
witness:
  G: '(TopologyByExample.AffineProfile.affine ℚ)'
  X: 'ℚ'
witness_proofs:
  infinite-order: 'TopologyByExample.AffineProfile.infinite_order'
  doubly-transitive: 'TopologyByExample.AffineProfile.two'
  free: 'TopologyByExample.AffineProfile.free_element'
example: 'the affine group of $\mathbb Q$'
example_name: 'the marked contact topology of the rational affine group'
order: 1
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the marked contact topology of a doubly transitive non-torsion group with a fixed-point-free element'
---
## Definition

Take a [marked contact
topology](../../families/marked-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
some element moves every point, and some element of $G$ has infinite order.

For example, let $G$ be the group of affine maps $x\mapsto\alpha x+\beta$ of
$X=\mathbb Q$ with $\alpha\ne0$. The affine group [acts
sparsely](../../theorems/affine-group-escapes.md). For $x\ne y$ and $u\ne v$
in $\mathbb Q$, the affine map of slope $(u-v)/(x-y)$ sending $x$ to $u$ also
sends $y$ to $v$. The translation $x\mapsto x+1$ moves every point, and it has
infinite order.

## Description

The space is [strongly
2-homogeneous](../../families/marked-contact-topologies/values/strongly-two.md),
but some homeomorphism [has no fixed
point](../../families/marked-contact-topologies/values/no-fixed-point.md). The
homeomorphism group is
[countable](../../families/marked-contact-topologies/values/countable-group.md)
and [not
torsion](../../families/marked-contact-topologies/values/not-torsion.md). It
is [a topological
group](../../families/marked-contact-topologies/values/compact-open.md) in the
compact-open topology.
