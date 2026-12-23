---
name: 'Metacompact refinement of a pseudocompact space that no countable set separates'
family: metacompact-maximal-refinements
hypothesis: [pseudocompact, not-separated]
order: 1
witness: {X: 'TopologyByExample.BucketHandle.Space'}
witness_proofs:
  not-separated: 'TopologyByExample.BucketHandle.connected_facts_space.2.1'
example: 'the bucket-handle continuum'
example_name: 'the metacompact refinement of the bucket-handle continuum'
construction: base
lean:
  module: TopologyByExample.Spaces.BucketHandleRefinements
forms:
  subject: 'the metacompact refinement of a pseudocompact space that no countable set separates'
---
## Definition

Let $X$ be a pseudocompact space that has a [metacompact refinement](../../families/metacompact-maximal-refinements/index.md). Suppose that $X\setminus D$ is connected for every countable $D\subseteq X$. Take the metacompact refinement of $X$.

An example is the [bucket-handle continuum](../bucket-handle/index.md). It is compact, metrizable and connected. [Its connected subsets are nowhere dense or dense, and no countable set separates it](../bucket-handle/results/connected-subsets.md).

## Description

The space is [biconnected](../../families/metacompact-maximal-refinements/values/biconnected.md) and has [no dispersion point](../../families/metacompact-maximal-refinements/values/has-dispersion-point.md). It has [no countable dispersion set](../../families/metacompact-maximal-refinements/values/no-countable-dispersion-set.md). It has [cardinality $\mathfrak c$](../../families/metacompact-maximal-refinements/values/cardinality-c.md). It is [functionally Hausdorff](../../families/metacompact-maximal-refinements/values/functionally-hausdorff.md), [metacompact](../../families/metacompact-maximal-refinements/values/metacompact.md) and [anticompact](../../families/metacompact-maximal-refinements/values/anticompact.md), and it satisfies the [countable chain condition](../../families/metacompact-maximal-refinements/values/countable-chain-condition.md). It is [pseudocompact](../../families/metacompact-maximal-refinements/values/pseudocompact.md), and it is neither [countably tight](../../families/metacompact-maximal-refinements/values/countable-tightness.md) nor [Lindelöf](../../families/metacompact-maximal-refinements/values/lindelof.md) nor [semiregular](../../families/metacompact-maximal-refinements/values/semiregular.md).
