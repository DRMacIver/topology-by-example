---
name: The two-vertex fan with isolated leaves
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleFan.Space Unit
  module: TopologyByExample.Spaces.DoubleFan
forms:
  subject: the two-vertex fan with isolated leaves
---
## Definition

Take two vertices $v_0,v_1$ and isolated points $e_0,e_1$ and
$p_{n,k}$ for $n,k\in\mathbb N$, all distinct. A set is open if,
for each $v_i$ it contains, it also contains $e_i$ and all but
finitely many points of each row $\{p_{n,k}:k\in\mathbb N\}$.
These conditions pass to unions and finite intersections.

## Description

This [countable](countable.md) [submaximal](submaximal.md)
[almost P-space](almost-p-space.md) fails
[$\alpha_4$](alpha-4.md).
