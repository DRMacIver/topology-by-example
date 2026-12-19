---
name: Four-point particular point space
construction:
  operator: closed-extension
  args: [three-point-discrete]
lean:
  type: TopologyByExample.ClosedExtension (Fin 3)
  module: TopologyByExample.Spaces.ParticularFour
forms:
  subject: the four-point particular point space
---
## Definition

Adjoin a point $p$ to the [three-point discrete space](../three-point-discrete/index.md)
by taking its [closed extension](../../operators/closed-extension.md).
The nonempty open sets are precisely the sets containing $p$.

## Description

The three smallest open neighbourhoods of the ordinary points all
contain $p$. They witness the failure of
[dimension at most one](dim-at-most-one.md).
