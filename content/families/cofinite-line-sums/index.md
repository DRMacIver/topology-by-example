---
name: Sums of lines with two cofinite points
parameters: 'an infinite discrete space $D$'
conditions:
  - {id: countable, statement: '$D$ is countably infinite', lean: Countable D}
  - {id: uncountable, statement: '$D$ is uncountable', lean: Uncountable D}
lean:
  binders: '(D : Type u) [TopologicalSpace D] [DiscreteTopology D] [Infinite D]'
  space: TopologyByExample.CofiniteLineSums.Space D
  module: TopologyByExample.Spaces.CofiniteLineSums
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: '§5, Examples 5.1 and 5.7'
    note: 'For the covering strategy at a point with countable neighbourhood complements. Here the complements are finite and there are two such points over a sum of lines.'
forms:
  subject: a sum of lines with two cofinite points
---
## Definition

Take one copy of the real line for each element of an infinite discrete
space $D$. Adjoin two points $p$ and $q$ to $D\times\mathbb R$. A set is
open if its trace on each line is open and, whenever it contains $p$ or
$q$, its complement is finite. This is the
[double cofinite-point extension](../../operators/double-cofinite-point.md)
of $D\times\mathbb R$: apply the
[cofinite-point extension](../../operators/cofinite-point.md) twice, first
adding $p$ and then $q$.

## Description

Either extra point can join the lines. An injective path along a line
can end at $p$ instead of its usual endpoint, since near the end it
avoids any prescribed finite set. The resulting space is
[injectively path connected](values/injectively-path-connected.md),
but [no embedded arc starts at $q$](values/not-arc-connected.md).

The two ways of passing between lines give loops. Travel from one line
to another through $p$ and return through $q$. The two open sets obtained
by omitting one extra point at a time have infinitely many path components
in their intersection. As a result,
[first homology is infinitely generated](results/first-homology.md). In fact, the
[fundamental group](results/countable-quotients.md) at a point on a line
surjects onto every countable group.

The space is [compact](values/compact.md) and
[strategically Rothberger](values/strategically-rothberger.md).
[Compact Hausdorff subspaces detect closed sets](values/k3-space.md),
although [a sequence can have two limits](values/not-unique-sequential-limits.md).
Countably many lines give a [hereditarily separable](values/hereditarily-separable.md)
space. With uncountably many lines even the
[countable chain condition fails](values/not-countable-chain-condition.md).
