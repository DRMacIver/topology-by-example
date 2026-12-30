---
name: "Real line with the positive unit fractions removed"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PolishLineGap.nonempty}
lean:
  type: "TopologyByExample.PolishLineGap.Space"
  module: TopologyByExample.Spaces.ReciprocalDeletionClopens
forms:
  subject: the real line with the positive unit fractions removed
---
## Definition

Give
$$X=\mathbb R\setminus\{1/n:n=1,2,\ldots\}$$
the subspace topology of the [real line](../real-line/index.md).

## Description

The deleted points converge to $0$, which remains in $X$. The negative
half-line ends at $0$, and the open intervals between consecutive deleted
points accumulate there from the right. The space is
[completely metrizable](completely-metrizable.md) and
[$\sigma$-compact](sigma-compact.md), but $0$ has
[no compact neighbourhood](locally-compact.md).
