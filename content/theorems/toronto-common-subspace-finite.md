---
name: A common Toronto subspace for finitely many topologies
kind: general
concerns:
  properties: [countable, finite, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.simultaneous_finite
---
## Statement

For any sequence of topologies $(\tau_n)$ on an infinite set
and any $k\in\mathbb N$ there is a countably infinite set that is
[Toronto](../properties/toronto.md) for each $\tau_i$ with $i\le k$.

## Proof

Take the tail starting at index $k$ in
[simultaneous selection](toronto-simultaneous-selection.md).
Its points are distinct and every one of the specified topologies
makes it Toronto. $\blacksquare$
