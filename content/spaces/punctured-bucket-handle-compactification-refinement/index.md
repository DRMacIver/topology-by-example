---
name: 'Separable refinement of a pseudocompact space with $2^{\mathfrak c}$ points'
family: separable-maximal-refinements
hypothesis: [escaping, pseudocompact, power]
order: 3
witness: {X: 'TopologyByExample.BucketHandle.BetaPunctured'}
witness_proofs:
  escaping: 'TopologyByExample.BucketHandle.hasEscapingDenseSequences_beta'
  power: 'TopologyByExample.BucketHandle.mk_beta'
example: 'the Stone–Čech compactification of the bucket-handle continuum without a point'
example_name: 'the separable refinement of the compactified punctured bucket-handle continuum'
construction: base
lean:
  module: TopologyByExample.Spaces.BucketHandleRefinements
forms:
  subject: 'the separable refinement of a pseudocompact space with $2^{\mathfrak c}$ points'
---
## Definition

Let $X$ be a space of cardinality $2^{\mathfrak c}$ that has a [separable refinement](../../families/separable-maximal-refinements/index.md). Suppose that $X$ is pseudocompact, and that for every countable $D\subseteq X$ there are different points $q_0,q_1,\dots$ of $X\setminus D$ such that $\{q_k:k\ge n\}$ is dense in $X$ for every $n$. Take the separable refinement of $X$.

An example is the Stone–Čech compactification $\beta P$ of $P=B\setminus\{o\}$, where $B$ is the [bucket-handle continuum](../bucket-handle/index.md) and $o$ is the point all of whose coordinates are $0$. It is separable, because $P$ is separable. [It is connected, its connected subsets are nowhere dense or dense, it has the required sequences, and its cardinality is $2^{\mathfrak c}$](../bucket-handle/results/punctured-compactification.md).

## Description

The space is [biconnected](../../families/separable-maximal-refinements/values/biconnected.md) and has [no dispersion point](../../families/separable-maximal-refinements/values/has-dispersion-point.md), but it has a [countable dispersion set](../../families/separable-maximal-refinements/values/has-countable-dispersion-set.md). It has [cardinality $2^{\mathfrak c}$](../../families/separable-maximal-refinements/values/cardinality-2-to-c.md). It is [functionally Hausdorff](../../families/separable-maximal-refinements/values/functionally-hausdorff.md), [separable](../../families/separable-maximal-refinements/values/separable.md), [anticompact](../../families/separable-maximal-refinements/values/anticompact.md) and [countably tight](../../families/separable-maximal-refinements/values/countable-tightness.md), and it is [pseudocompact](../../families/separable-maximal-refinements/values/pseudocompact.md). It is [countably metacompact](../../families/separable-maximal-refinements/values/countably-metacompact.md), but it is neither [countably paracompact](../../families/separable-maximal-refinements/values/countably-paracompact.md) nor [Lindelöf](../../families/separable-maximal-refinements/values/lindelof.md) nor [semiregular](../../families/separable-maximal-refinements/values/semiregular.md).
