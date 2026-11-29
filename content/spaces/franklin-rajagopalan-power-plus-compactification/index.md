---
name: Sum of the countable power of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology
aliases: []
construction:
  operator: sum
  args: [franklin-rajagopalan-power, rational-sequence-compactification]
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

Each of the properties first countable, second countable, separable, Lindelöf,
metrizable, Hausdorff, compact, σ-compact, countably compact, sequentially compact
and weakly locally compact holds of a disjoint sum exactly when it holds of both
summands (see the [sum](../../operators/sum.md) construction). Both summands are
separable, Hausdorff, countably compact and sequentially compact, so the sum is
too. The space $X^{\mathbb{N}}$ is neither compact, Lindelöf nor weakly locally
compact, so the sum is neither compact, σ-compact, Lindelöf nor weakly locally
compact. The space $Y$ is
[not first countable](../rational-sequence-compactification/first-countable.md),
so the sum is not first countable, hence neither second countable nor
metrizable. Unlike $X^{\mathbb{N}}$, whose first countability depends on the tower
number, the sum has all these values in ZFC: it is a separable, countably compact,
sequentially compact Hausdorff space that is neither compact, weakly locally
compact nor first countable.
