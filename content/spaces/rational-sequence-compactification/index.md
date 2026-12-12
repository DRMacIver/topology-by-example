---
name: One-point compactification of the rational sequence topology
aliases: []
construction:
  operator: one-point-compactification
  args: [rational-sequence-topology]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "OnePoint TopologyByExample.RationalSequence"
  module: TopologyByExample.Spaces.RationalSequenceCompactification
forms:
  subject: the one-point compactification of the rational sequence topology
---
## Definition

Let $X$ be the [rational sequence topology](../rational-sequence-topology/index.md)
on $\mathbb{R}$, with the sequences $s_x$, the basic neighbourhoods $B(x, n)$ and
the set $P$ of irrationals as defined there. The space is its
[one-point compactification](../../operators/one-point-compactification.md)
$X^* = X \cup \{\infty\}$: the open sets are the open sets of $X$ and the sets
$\{\infty\} \cup (X \setminus K)$ with $K \subseteq X$ closed and compact.

## Description

The space is compact, since
[one-point compactifications are compact](../../theorems/one-point-compactification-compact.md).
It is Hausdorff, since $X$ is
[Hausdorff](../rational-sequence-topology/t2.md) and
[weakly locally compact](../rational-sequence-topology/weakly-locally-compact.md)
and [a one-point compactification is Hausdorff exactly when the space is Hausdorff and weakly locally compact](../../theorems/one-point-compactification-t2.md).
It is separable, since $X$ is [separable](../rational-sequence-topology/separable.md)
and [a one-point compactification is separable exactly when the space is](../../theorems/one-point-compactification-separable.md).
Being compact, it is also
[σ-compact](../../theorems/compact-implies-sigma-compact.md),
[countably compact](../../theorems/compact-implies-countably-compact.md) and
[weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
and [Lindelöf](../../theorems/sigma-compact-implies-lindelof.md). It is
[sequentially compact](sequentially-compact.md) but
[not first countable](first-countable.md), at the point $\infty$. So a compact,
separable, sequentially compact Hausdorff space need not be first countable.
Not being first countable, it is neither second countable, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md),
nor metrizable, since
[metrizable spaces are first countable](../../theorems/metrizable-implies-first-countable.md).
