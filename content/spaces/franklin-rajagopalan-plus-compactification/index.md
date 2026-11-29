---
name: Sum of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology
aliases: []
construction:
  operator: sum
  args: [franklin-rajagopalan-space, rational-sequence-compactification]
lean:
  type: "TopologyByExample.FranklinRajagopalan ⊕ OnePoint TopologyByExample.RationalSequence"
  module: TopologyByExample.Slices.S3.Complete
forms:
  subject: the sum of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the
[Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md) $X$ and the
[one-point compactification of the rational sequence topology](../rational-sequence-compactification/index.md)
$Y$.

## Description

A disjoint sum has each of the properties first countable, second countable,
separable, Lindelöf, metrizable, Hausdorff, compact, σ-compact, countably
compact, sequentially compact and weakly locally compact exactly when both
summands have it (see the [sum](../../operators/sum.md) construction).

Both summands are separable, Hausdorff, countably compact, sequentially compact
and weakly locally compact, so the sum has these properties. The space $X$ is
[not compact](../franklin-rajagopalan-space/compact.md) and not Lindelöf, so the
sum is neither compact, σ-compact nor Lindelöf. The space $Y$ is
[not first countable](../rational-sequence-compactification/first-countable.md),
so the sum is not first countable, and hence neither second countable nor
metrizable. Whether $X$ is first countable depends on the tower number, but the
sum has all these values in ZFC: it is a separable, countably compact,
sequentially compact, weakly locally compact Hausdorff space that is neither
compact nor first countable.
