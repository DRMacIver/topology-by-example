---
name: 'Prüfer surface on a $\lambda$-set of size $\mathfrak b$'
aliases: [Prüfer surface on a bounding scale]
family: prufer-surfaces
hypothesis: [bounding, lambda]
order: 2
witness:
  A: TopologyByExample.Pruefer.scaleExample
witness_proofs:
  bounding: TopologyByExample.Pruefer.cardinality_example
  lambda: TopologyByExample.Pruefer.lambda_example
example: 'the real Cantor copy of the graph codes of a bounding scale'
example_name: the Prüfer surface on a bounding scale
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferExamples
forms:
  subject: 'a Prüfer surface on a $\lambda$-set of size $\mathfrak b$'
---
## Definition

Take the [partially Prüferised half-plane](../../families/prufer-surfaces/index.md)
$P_A$ for a set $A\subseteq\mathbb R$ of cardinality $\mathfrak b$ in
which every countable subset is relatively $G_\delta$.
For example, take the [graph codes of a bounding scale](../../theorems/prufer-scale-centres.md)
as points of the real Cantor set.

## Description

The surface is [pseudonormal](../../families/prufer-surfaces/values/pseudonormal.md).
Since $\mathfrak b$ is [uncountable](../../theorems/bounding-dominating-splitting-numbers.md),
the surface is [not normal](../../families/prufer-surfaces/values/not-normal.md)
and [not metrizable](../../families/prufer-surfaces/values/not-metrizable.md).
The existence of a [closed discrete subset of size continuum](closed-discrete-continuum.md)
depends on the size of $\mathfrak b$ relative to $\mathfrak c$.
