---
name: 'Metacompact refinement of a space with a countable dispersion set that is not pseudocompact'
family: metacompact-maximal-refinements
hypothesis: [not-pseudocompact, dispersion-set]
order: 3
witness: {X: 'TopologyByExample.MetricZFC.Planar'}
witness_proofs:
  not-pseudocompact: 'TopologyByExample.MetricZFC.not_pseudocompactSpace_planar'
  dispersion-set: 'TopologyByExample.LiphamDoubled.planar_hasCountableDispersionSet'
example: 'the Cantor tree biconnected set'
example_name: 'the metacompact refinement of the Cantor tree biconnected set'
construction: base
lean:
  module: TopologyByExample.Spaces.CantorTreeRefinement
forms:
  subject: 'the metacompact refinement of a space with a countable dispersion set that is not pseudocompact'
---
## Definition

Let $X$ be a space that has a [metacompact refinement](../../families/metacompact-maximal-refinements/index.md) and a countable dispersion set, and suppose that $X$ is not pseudocompact. Take the metacompact refinement of $X$.

An example is the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md) $M$. It is separable and metrizable, and it has a [countable dispersion set](../cantor-tree-biconnected-set/has-countable-dispersion-set.md). A connected subset of $M$ with more than one point is [dense](../cantor-tree-biconnected-set/biconnected.md), and a set with one point is nowhere dense, because $M$ is a connected T₁ space with more than one point. A pseudocompact metrizable space is compact. But [compact normal biconnected spaces are strongly connected](../../theorems/compact-normal-biconnected-implies-strongly-connected.md), which means that all their continuous real functions are constant. The metrizable space $M$ is biconnected and has more than one point, so it has nonconstant continuous real functions. Hence $M$ is not compact, and so it is not pseudocompact.

## Description

The space is [biconnected](../../families/metacompact-maximal-refinements/values/biconnected.md) and has [no dispersion point](../../families/metacompact-maximal-refinements/values/has-dispersion-point.md). It has a [countable dispersion set](../../families/metacompact-maximal-refinements/values/countable-dispersion-set.md). It has [cardinality $\mathfrak c$](../../families/metacompact-maximal-refinements/values/cardinality-c.md). It is [functionally Hausdorff](../../families/metacompact-maximal-refinements/values/functionally-hausdorff.md), [metacompact](../../families/metacompact-maximal-refinements/values/metacompact.md) and [anticompact](../../families/metacompact-maximal-refinements/values/anticompact.md), and it satisfies the [countable chain condition](../../families/metacompact-maximal-refinements/values/countable-chain-condition.md). It is [not pseudocompact](../../families/metacompact-maximal-refinements/values/not-pseudocompact.md), and it is neither [countably tight](../../families/metacompact-maximal-refinements/values/countable-tightness.md) nor [Lindelöf](../../families/metacompact-maximal-refinements/values/lindelof.md) nor [semiregular](../../families/metacompact-maximal-refinements/values/semiregular.md).
