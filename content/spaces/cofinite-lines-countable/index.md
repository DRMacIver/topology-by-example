---
name: Countably many lines with two cofinite points
family: cofinite-line-sums
hypothesis: [countable]
hypothesis_phrase: '$D$ is countably infinite'
order: 1
witness: {D: 'ℕ'}
example: 'the discrete space of natural numbers'
example_name: 'two cofinite points over the sum of lines indexed by $\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteLineSums
forms:
  subject: a sum of countably many lines with two cofinite points
---
## Definition

Take the [sum of lines with two cofinite points](../../families/cofinite-line-sums/index.md) for a countably infinite discrete index space $D$, for example the [natural numbers](../discrete-naturals/index.md).

## Description

The space is [hereditarily separable](../../families/cofinite-line-sums/values/hereditarily-separable.md) and [hereditarily Lindelöf](../../families/cofinite-line-sums/values/hereditarily-lindelof.md). The two extra points together with the rational points on every line form a [countable dispersion set](../../families/cofinite-line-sums/values/has-countable-dispersion-set.md).

Despite having a [winning strategy in the Rothberger game](../../families/cofinite-line-sums/values/strategically-rothberger.md), this [$k_3$-space](../../families/cofinite-line-sums/values/k3-space.md) has [nonconstant injective paths](../../families/cofinite-line-sums/values/injectively-path-connected.md) and [infinitely generated first homology](../../families/cofinite-line-sums/results/first-homology.md).
