---
name: Refined rigid tree with an apex
construction: base
conditions:
  - {condition: inseparable-point, status: lean, lean: TopologyByExample.densePoint_inseparable}
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RefinedTreeApex.Space
  module: TopologyByExample.Spaces.RefinedTreeApex
forms:
  subject: the refined rigid tree with an apex
---
## Definition

Adjoin a point $p$ to the [rigid tree with a closed first level](../refined-rigid-tree/index.md)
$T$. A set $U$ is open if $U \cap T$ is open in $T$ and, whenever $p \in U$,
the trace $U \cap T$ is dense in $T$.

## Description

Every neighbourhood of $p$ meets every nonempty open set. This makes the space
[connected](connected.md) and singles out $p$ under homeomorphisms, so
[rigidity](rigid.md) passes from the tree to the extension. The first level
stays closed and prevents [compactness](compact.md).
