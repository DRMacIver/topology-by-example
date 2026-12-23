---
name: Sum of the countable power of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology
aliases: []
construction:
  operator: sum
  args: [franklin-rajagopalan-power, rational-sequence-compactification]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "(ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence"
  module: TopologyByExample.Slices.S3.Complete
forms:
  subject: the sum of the countable power of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $X^{\mathbb{N}} \sqcup Y$
of the [countable power of the Franklin–Rajagopalan space](../franklin-rajagopalan-power/index.md)
$X^{\mathbb{N}}$ and the
[one-point compactification of the rational sequence topology](../rational-sequence-compactification/index.md)
$Y$.

## Description

A disjoint sum has each of the properties first countable, second countable,
separable, Lindelöf, metrizable, Hausdorff, compact, σ-compact, countably
compact, sequentially compact and weakly locally compact exactly when both
summands have it (see the [sum](../../operators/sum.md) construction).

Both summands are separable, Hausdorff, countably compact and sequentially
compact, so the sum has these properties. The space $X^{\mathbb{N}}$ is
[neither compact, Lindelöf nor weakly locally compact](../franklin-rajagopalan-power/index.md),
so the sum is neither compact, σ-compact, Lindelöf nor weakly
locally compact. The space $Y$ is
[not first countable](../rational-sequence-compactification/first-countable.md),
so the sum is not first countable, and hence neither second countable nor
metrizable. Whether $X^{\mathbb{N}}$ is first countable depends on the tower
number, but the sum has all these values in ZFC: it is a separable, countably
compact, sequentially compact Hausdorff space that is neither compact, weakly
locally compact nor first countable.

The space $X^{\mathbb{N}}$ is [normal](../franklin-rajagopalan-power/normal.md), and
$Y$ is [compact and Hausdorff](../rational-sequence-compactification/index.md), so normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md).
So the sum is normal, since
[a disjoint sum is normal iff both summands are](../../theorems/sum-normal.md).
