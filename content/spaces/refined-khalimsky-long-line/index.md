---
name: Nowhere dense refinement of the two-sided Khalimsky long line
construction:
  operator: nowhere-dense-refinement
  args: [khalimsky-long-line]
lean:
  type: TopologyByExample.KhalimskyLongLine.Refined
  module: TopologyByExample.Spaces.KhalimskyAlpha
forms:
  subject: the refined two-sided Khalimsky long line
---
## Definition

Take the [nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
of the [two-sided Khalimsky long line](../khalimsky-long-line/index.md).
Its isolated points are dense by
[scatteredness](../khalimsky-long-line/scattered.md).
Thus a neighbourhood base at each point $x$ is obtained by retaining
only $x$ and the isolated points of each original basic neighbourhood.

## Description

The original line is [first countable](../khalimsky-long-line/first-countable.md)
and [ω-bounded](../khalimsky-long-line/omega-bounded.md), hence
[countably compact](../../theorems/omega-bounded-implies-countably-compact.md)
and [feebly compact](../../theorems/countably-compact-implies-feebly-compact.md).
The refinement is still
[first countable](../../theorems/nowhere-dense-refinement-first-countable.md)
and [feebly compact](../../theorems/nowhere-dense-refinement-feebly-compact.md),
so it is [selectively sequentially pseudocompact](../../theorems/first-countable-feebly-compact-imply-selectively-sequentially-pseudocompact.md).
The [isolated points remain dense](../../theorems/nowhere-dense-refinement-dense-isolated-points.md).
Thus the space is also
[countably pracompact](../../theorems/feebly-compact-dense-isolated-points-imply-countably-pracompact.md).
Density of the isolated points and the
[nodec property](../../theorems/nowhere-dense-refinement-nodec.md)
give [submaximality](../../theorems/nodec-dense-isolated-points-imply-submaximal.md).
The [cut-point property](../khalimsky-long-line/cut-point-space.md)
also [survives the refinement](../../theorems/nowhere-dense-refinement-cut-point-space.md).
