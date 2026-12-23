---
name: 'Metacompact refinement of a space that is not pseudocompact and that no countable set separates'
family: metacompact-maximal-refinements
hypothesis: [not-pseudocompact, not-separated]
order: 2
witness: {X: 'TopologyByExample.BucketHandle.Punctured'}
witness_proofs:
  not-separated: 'TopologyByExample.BucketHandle.connected_facts_punctured.2.1'
  not-pseudocompact: 'TopologyByExample.BucketHandle.not_pseudocompactSpace_punctured'
example: 'the bucket-handle continuum without a point'
example_name: 'the metacompact refinement of the bucket-handle continuum without a point'
construction: base
lean:
  module: TopologyByExample.Spaces.BucketHandleRefinements
forms:
  subject: 'the metacompact refinement of a space that is not pseudocompact and that no countable set separates'
---
## Definition

Let $X$ be a space that is not pseudocompact and that has a [metacompact refinement](../../families/metacompact-maximal-refinements/index.md). Suppose that $X\setminus D$ is connected for every countable $D\subseteq X$. Take the metacompact refinement of $X$.

An example is the space $B\setminus\{o\}$, where $B$ is the [bucket-handle continuum](../bucket-handle/index.md) and $o$ is the point all of whose coordinates are $0$. It is second countable and metrizable. [It is connected but not pseudocompact, its connected subsets are nowhere dense or dense, and no countable set separates it](../bucket-handle/results/punctured-connected-subsets.md).

## Description

The space is [biconnected](../../families/metacompact-maximal-refinements/values/biconnected.md) and has [no dispersion point](../../families/metacompact-maximal-refinements/values/has-dispersion-point.md). It has [no countable dispersion set](../../families/metacompact-maximal-refinements/values/no-countable-dispersion-set.md). It has [cardinality $\mathfrak c$](../../families/metacompact-maximal-refinements/values/cardinality-c.md). It is [functionally Hausdorff](../../families/metacompact-maximal-refinements/values/functionally-hausdorff.md), [metacompact](../../families/metacompact-maximal-refinements/values/metacompact.md) and [anticompact](../../families/metacompact-maximal-refinements/values/anticompact.md), and it satisfies the [countable chain condition](../../families/metacompact-maximal-refinements/values/countable-chain-condition.md). It is [not pseudocompact](../../families/metacompact-maximal-refinements/values/not-pseudocompact.md), and it is neither [countably tight](../../families/metacompact-maximal-refinements/values/countable-tightness.md) nor [Lindelöf](../../families/metacompact-maximal-refinements/values/lindelof.md) nor [semiregular](../../families/metacompact-maximal-refinements/values/semiregular.md).
