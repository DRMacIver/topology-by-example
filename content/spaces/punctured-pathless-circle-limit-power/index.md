---
name: Punctured fourth power of the pathless circle limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Pathless.Punctured
  module: TopologyByExample.Spaces.PathlessPuncture
forms:
  subject: the punctured fourth power of the pathless circle limit
---
## Definition

Let $K$ be the [pathless circle limit](../pathless-circle-limit/index.md)
and $C$ its [cube](../pathless-circle-limit-cube/index.md).
Put $X=K$.

Delete one point $(a,b)$ of $X\times C$ and take the subspace topology.
