---
name: Reciprocal line
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ReciprocalLine
  module: TopologyByExample.Spaces.ReciprocalLine
forms:
  subject: the reciprocal line
---
## Definition

The **reciprocal line** is $\mathbb R$ with the following topology.
For $x\in\mathbb R$ put
$$
 H_x=\{x+1/(n+1):n\in\mathbb N\}.
$$
A set is open if for each of its points $x$ it contains
$(x-\varepsilon,x+\varepsilon)\setminus H_x$ for some $\varepsilon>0$.

These sets form a neighbourhood base at $x$. Indeed, $H_x$ is closed
in this topology. Its complement contains a basic neighbourhood at
$x$ by definition, and every other point of the complement has a
Euclidean neighbourhood missing $H_x$, since $x$ is its only Euclidean
accumulation point.

## Description

The reciprocal line is a [Hausdorff](t2.md)
[cut-point space](cut-point-space.md) with
[no isolated points](has-isolated-point.md).
Its [homeomorphisms are exactly the translations](results/translations.md).
Thus the [group is abelian](abelian-homeomorphism-group.md) and
[acts transitively](homogeneous.md), yet some
[homeomorphisms have no fixed point](homeomorphism-fixed-point-property.md)
and [every point stabilizer is trivial](nontrivial-point-stabilizers.md).
This shows why strong connectedness matters for both
[fixed points](../../theorems/strongly-connected-abelian-finite-orbits-cut.md)
and [point stabilizers](../../theorems/strongly-connected-abelian-cut-stabilizers.md)
at a cut.
