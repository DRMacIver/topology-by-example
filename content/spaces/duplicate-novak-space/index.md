---
name: Alexandroff duplicate of Novák’s space
construction:
  operator: alexandroff-duplicate
  args: [novak-space]
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.NovakSpace.Carrier
  module: TopologyByExample.Operators.ConsolidatedPart05
forms:
  subject: the Alexandroff duplicate of Novák’s space
---
## Definition

Let $X$ be [Novák’s space](../novak-space/index.md). Its
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) has
underlying set $X\times\{0,1\}$. Each point $(x,1)$ is isolated.
A basic neighbourhood of $(x,0)$ has the form
$$
(U\times\{0,1\})\setminus(F\times\{1\}),
$$
where $U$ is an open neighbourhood of $x$ in $X$ and $F$ is a finite
subset of $X$.

## Description

The duplicate is [countably compact](../../theorems/alexandroff-duplicate-countably-compact.md).
If a sequence visits some isolated point $(x,1)$ infinitely often,
that point is a cluster point. Otherwise the sequence eventually avoids
each finite set of such points. Its projection has a cluster point $y$
by [countable compactness of $X$](../novak-space/countably-compact.md),
so the basic neighbourhoods above show that $(y,0)$ is a cluster point
of the original sequence.

The duplicate is also [anticompact](../../theorems/alexandroff-duplicate-anticompact.md).
Any compact set projects to a [finite subset of $X$](../novak-space/anticompact.md),
and each fibre has just two points.

Although $X$ is [separable](../novak-space/separable.md), it has
[cardinality $2^{\mathfrak c}$](../novak-space/results/cardinality.md).
The isolated outer points give that many pairwise disjoint open
singletons in the duplicate. Hence the duplicate
[fails the countable chain condition](../../theorems/alexandroff-duplicate-countable-chain-condition.md)
and is [not separable](../../theorems/separable-implies-countable-chain-condition.md).
