---
name: Complete Bernstein space over Balogh’s Dowker space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.Balogh.Bernstein
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: the complete Bernstein space over Balogh’s Dowker space
---
## Definition

Let $D$ be [Balogh’s Dowker space](../balogh-dowker/index.md). Let $P$ be [Bernstein’s connected set](../bernstein-connected-set/index.md), with the metric inherited from the plane under the maximum norm. Choose $p_0,p_1\in P$ of first coordinates $0,1$, respectively. To each ordered pair of distinct vertices $x,y\in D$ attach a copy of $P$, identifying $p_0$ with $x$ and $p_1$ with $y$. Apart from those identifications the copies are disjoint.

A subset $W$ is open precisely when its vertex trace is open in $D$, its inverse image in each copy of $P$ is open, and at each vertex $x\in W$ there is an open neighbourhood $U$ of $x$ in $D$ contained in $W$ such that every edge with both endpoints in $U$ lies in $W$.

## Description

The space is [connected](connected.md), [locally connected](locally-connected.md), and [totally path disconnected](totally-path-disconnected.md). It is [Hausdorff](t2.md) and [hereditarily normal](completely-normal.md). Its closed vertex subspace witnesses [failure of countable metacompactness](countably-metacompact.md).
