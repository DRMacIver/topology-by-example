---
name: The two-vertex fan with indiscrete blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleFan.Space ℕ
  module: TopologyByExample.Spaces.DoubleFan
forms:
  subject: the two-vertex fan with indiscrete blocks
---
## Definition

Take two vertices $v_0,v_1$, two sets $E_0,E_1$ and a countable
array of sets $B_{n,k}$ for $n,k\in\mathbb N$. The sets, called
blocks, are pairwise disjoint copies of $\mathbb N$, disjoint also
from the vertices.

A set is open if it contains each block it meets and, for each
$v_i$ it contains, it includes $E_i$ and all but finitely many
blocks of each row $(B_{n,k})_{k\in\mathbb N}$. These conditions
pass to unions and finite intersections. Thus each block is open
and has the indiscrete topology.

## Description

The space is [countable](countable.md), [nodec](nodec.md),
[ω-resolvable](omega-resolvable.md) and an [almost P-space](almost-p-space.md).
It fails [$\alpha_4$](alpha-4.md). The vertices lie in the same
[quasicomponent but different components](connected-quasicomponents.md).
