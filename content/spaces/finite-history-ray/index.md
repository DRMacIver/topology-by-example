---
name: Finite-history ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteHistoryRay.Space ℚ
  module: TopologyByExample.Spaces.FiniteHistoryRay
forms:
  subject: the finite-history ray
---
## Definition

A point $(t,f)$ has rational height $t$ and a history $f:\mathbb Q\to\mathbb Q$
with finite support contained in $(-\infty,t)$. Write $(t,f)<(u,g)$ if
$t<u$ and $f(i)=g(i)$ for every $i<t$.

The strict upper cones $C(x)=\{y:x<y\}$ form a base. Indeed, truncating
a history at any lower height gives a predecessor, and any two
predecessors of the same point are comparable.

## Description

The ray is [countable](countable.md) and [connected](connected.md).
Homeomorphisms supported in a cone [act transitively](strongly-locally-homogeneous.md)
on that cone. Yet [two countable dense sets](countable-dense-homogeneous.md)
need not be carried to one another. Branching makes the
[compact-open topology](compact-open-homeo-group.md) on the homeomorphism
group the topology of agreement on finite sets.
