---
name: Punctured product of the pathless porcupine and cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Pathless.PuncturedSpiny
  module: TopologyByExample.Spaces.PathlessPuncture
forms:
  subject: the punctured product of the pathless porcupine and cube
---
## Definition

Let $K$ be the [pathless circle limit](../pathless-circle-limit/index.md)
and $C$ its [cube](../pathless-circle-limit-cube/index.md).
Build a porcupine $X$ by taking a spine $K$ and attaching a copy of
$K$ at every point, using a fixed point of $K$ as the attachment
point in each arm. Off the spine use the topology of the punctured arm.
A basic neighbourhood at a spine point consists of a neighbourhood
in its own arm together with all other arms over a neighbourhood
of the point in the spine.

Delete one point $(a,b)$ of $X\times C$ and take the subspace topology.
