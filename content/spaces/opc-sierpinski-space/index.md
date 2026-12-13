---
name: One-point compactification of the Sierpiński space
construction:
  operator: one-point-compactification
  args: [sierpinski-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint Prop
  module: TopologyByExample.Operators.CoreOnePointTransfers
forms:
  subject: the one-point compactification of the Sierpiński space
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[Sierpiński space](../sierpinski-space/index.md).

## Description

Because the Sierpiński space is nonempty and compact, the adjoined point $\infty$ is isolated, so
this space is [not connected](connected.md). Consequently it is neither biconnected, nor
hyperconnected, nor strongly connected, nor ultraconnected, nor does it have a dispersion point,
even though the Sierpiński space has all six properties.
