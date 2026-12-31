---
name: Hyperconnected open sets in nodec Lindelöf Σ-spaces
kind: general
concerns:
  properties: [nodec, lindelof-sigma, hyperconnected]
status: lean
lean: TopologyByExample.NodecSpace.countable_outside_part
---
## Statement

In a [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md)
all but countably many points have a
[hyperconnected](../properties/hyperconnected.md) open neighbourhood.

## Proof

Let $R$ be the set of points without a hyperconnected open
neighbourhood. Each compact set meets $R$ in
[only finitely many points](nodec-compact-hyperconnected.md).
A subset of a Lindelöf Σ-space with this property is
[countable](lindelof-sigma-finite-compact-traces.md). $\blacksquare$
