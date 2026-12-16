---
name: Acyclic presentation complex with a five-sheeted cover
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FivePresentation.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FivePresentation.nontrivial}
lean:
  type: TopologyByExample.Presentation.Five.Space
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the acyclic presentation complex with a five-sheeted cover
---
## Definition

In Lucas Wiman's construction, let $B$ be a
[figure-eight](../figure-eight/index.md) with oriented petals $a,b$ and
common vertex $o$. Write $c$ for the loop which first follows $b$ backwards
and then follows $a$. Define $f:B\to B$ by sending the first petal around
$a$ twice and then backwards around $b$ three times, and the second around
$a$ twice and then backwards around $c$ five times. Each concatenation
uses half the parameter interval for each part. Associate repeated
traversals to the left before reversing a path.

Take the mapping cone $P$ of $f$. In the disjoint sum of the target
$B$ and $B\times[0,1]$, identify $(x,0)$ with $f(x)$ and collapse
$B\times\{1\}$ to one point. Give $P$ the quotient topology.

## Description

This [compact](compact.md) [CW complex](cw-complex.md)
is [acyclic](acyclic.md). The [attaching relations](results/relations.md)
and the [five-sheeted covering](results/generators.md) give a
[nonabelian fundamental group](abelian-fundamental-group.md)
with [torsion](torsion-free-fundamental-group.md).
The complex is also [not aspherical](aspherical.md).
