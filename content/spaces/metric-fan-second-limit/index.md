---
name: Metric fan with a second limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MetricFanCap.Space
  module: TopologyByExample.Spaces.MetricFanCapGroup
forms:
  subject: the metric fan with a second limit
---
## Definition

Let $F$ be the [metric fan](../metric-fan/index.md) with vertex
$v$ and [isolated points](../metric-fan/almost-discrete.md)
$D=F\setminus\{v\}$. Adjoin one point $q$. Declare the open sets
to be the open subsets of $F$ together with $D\cup\{q\}$ and the
whole space. These sets form a topology since $D$ is open in $F$.

## Description

The resulting space is [compact](compact.md),
[submaximal](submaximal.md) and [superconnected](superconnected.md).
The original fan is still open, so the space
[fails local connectedness](locally-connected.md).
Its homeomorphisms [do not form a topological group in the compact-open topology](compact-open-homeo-group.md).
