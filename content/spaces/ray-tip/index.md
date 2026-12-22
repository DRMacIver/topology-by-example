---
name: Khalimsky ray with a tip
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RayTip.Space
  module: TopologyByExample.Spaces.RayTip
forms:
  subject: the Khalimsky ray with a tip
---
## Definition

Take vertices $v_n$ and edges $e_n$ for $n\in\mathbb N$, and a tip $p$.
The vertices are isolated. Give each edge $e_n$ the least neighbourhood
$S_n=\{e_n,v_n,v_{n+1}\}$. At $p$ use the neighbourhood basis
$T_N=\{p\}\cup\{v_n:n\ge N\}$.

These sets together with the vertex singletons form a basis. At a
vertex in an intersection we can take its singleton. An edge occurs
in just one basic set, and the basic sets at $p$ are nested.

## Description

The vertices converge to the tip, while the edges have
[no accumulation point](limit-point-compact.md).
The space is [connected](connected.md), yet
[no path](path-connected.md) joins $v_0$ to $p$.
