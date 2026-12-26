---
name: A space is nodec iff every nowhere dense subset is discrete
kind: general
concerns:
  properties: [nodec, discrete]
status: lean
lean: TopologyByExample.NodecSpace.iff_discrete
---
## Statement

A space is [nodec](../properties/nodec.md) if and only if every nowhere
dense subset is [discrete](../properties/discrete.md) in its subspace topology.

## Proof

*If every nowhere dense set is closed.* Every subset of a nowhere dense
set $A$ is nowhere dense, hence closed. Thus every subset of $A$ is closed
in $A$, so $A$ is discrete.

*If every nowhere dense set is discrete.* For a nowhere dense set $A$,
the closure $\overline A$ is also nowhere dense and therefore discrete.
Hence $A$ is closed in $\overline A$, so it is closed in the whole space.
$\blacksquare$
