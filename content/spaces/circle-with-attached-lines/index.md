---
name: Circle with a line attached at every point
construction:
  operator: attached-lines
  args: [circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines Circle
  module: TopologyByExample.Theorems.Connectedness.Bundle13
forms:
  subject: the circle with a line attached at every point
---
## Definition

Take the [circle](../circle/index.md) $S^1$ and
[attach a line](../../operators/attached-lines.md) at each point.
A subset of $S^1\times\mathbb R$ is open if its trace on the circle
$S^1\times\{0\}$ is open in the circle and its trace on every line
$\{z\}\times\mathbb R$ is open in that line.

## Description

[Every point is a cut point](../../theorems/attached-lines-cut-point-space.md). Even after attaching
all these lines the space has the [homotopy type of the circle](../../theorems/attached-lines-homotopy-equivalence.md),
and in particular it has [vanishing Euler characteristic](../../theorems/attached-lines-euler-characteristic-zero.md).
