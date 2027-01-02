---
name: 'Marked contact topology of a doubly transitive torsion group with a fixed-point-free element'
family: marked-contact-topologies
hypothesis: [periodic, doubly-transitive, free]
hypothesis_phrase: '$G$ is doubly transitive, some element moves every point, and every element of $G$ has finite order'
witness:
  G: '(TopologyByExample.AffineProfile.affine TopologyByExample.TorsionAction.F)'
  X: 'TopologyByExample.TorsionAction.F'
witness_proofs:
  periodic: 'TopologyByExample.TorsionAction.affine_period'
  doubly-transitive: 'TopologyByExample.AffineProfile.two'
  free: 'TopologyByExample.AffineProfile.free_element'
example: 'the affine group of the algebraic closure of the field with three elements'
example_name: 'the marked contact topology of the affine group in characteristic three'
order: 2
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ContactRigid.MarkedContact.infinite, lean_proof: "TopologyByExample.ContactRigid.MarkedContact.infinite.instNontrivial"}
lean:
  module: TopologyByExample.Spaces.ContactRigid.Groups.LineActions
forms:
  subject: 'the marked contact topology of a doubly transitive torsion group with a fixed-point-free element'
---
## Definition

Take a [marked contact
topology](../../families/marked-contact-topologies/index.md) of an action of
$G$ on $X$ in which $G$ is transitive on ordered pairs of distinct points,
some element moves every point, and every element of $G$ has finite order.

For example, let $K$ be an algebraic closure of the field with three elements,
and let $G$ be the group of affine maps $x\mapsto\alpha x+\beta$ of $X=K$ with
$\alpha\ne0$. The affine group [acts
sparsely](../../theorems/affine-group-escapes.md). For $x\ne y$ and $u\ne v$
in $K$, the affine map of slope $(u-v)/(x-y)$ sending $x$ to $u$ also sends
$y$ to $v$. The translation $x\mapsto x+1$ moves every point. Each element has
[finite order](../../theorems/periodic-projective-permutations.md).

## Description

The space is [strongly
2-homogeneous](../../families/marked-contact-topologies/values/strongly-two.md),
but some homeomorphism [has no fixed
point](../../families/marked-contact-topologies/values/no-fixed-point.md). The
homeomorphism group is
[countable](../../families/marked-contact-topologies/values/countable-group.md)
and [torsion](../../families/marked-contact-topologies/values/torsion.md). It
is [a topological
group](../../families/marked-contact-topologies/values/compact-open.md) in the
compact-open topology.
