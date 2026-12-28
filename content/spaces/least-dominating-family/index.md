---
name: Dominating family of minimum size
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.LeastDominating.Space
  module: TopologyByExample.Spaces.LeastDominating
forms:
  subject: the dominating family
---
## Definition

For $f,g\in\mathbb N^{\mathbb N}$ write $f\leq^* g$ if $f(n)\leq g(n)$
for all but finitely many $n$. Choose a set $D$ of least possible
cardinality such that for each $f$ there is a $g\in D$ with $f\leq^* g$.
Give $D$ the subspace topology from [Baire space](../baire-space/index.md).

## Description

The size of $D$ is the dominating number $\mathfrak d$.
The coordinate functions give a sequence of open covers witnessing
[failure of the Menger property](menger.md). This can happen in
a metrizable space of [size less than the continuum](cardinality-less-than-c.md).
