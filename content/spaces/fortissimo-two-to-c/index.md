---
name: "Fortissimo space of cardinality $2^{\\mathfrak{c}}$"
aliases: []
family: fortissimo-spaces
hypothesis: [uncountable]
witness: {X: "Set ℝ"}
witness_proofs: {uncountable: TopologyByExample.FortissimoTwoToC.uncountable}
example: "the subsets of the real line with one point added"
# witness_proofs: {<condition>: <Lean term>}   (where instance search cannot prove one)
# hypothesis_phrase: "$X$ is countably infinite"   (optional: the hypothesis in words)
# example_name: "the discrete space $\\mathbb{N}$"   (optional: the example's name, as an argument of a construction)
# order: 1   (optional: its position among the family's members, smaller parameters first)
construction: base
# Every value the row needs should come from a family value whose `when` the hypothesis
# implies; a value file here is proved for the witness only (marked so on the site).
lean:
  module: TopologyByExample.Spaces.RealAndMetric.Bundle05
# forms: {subject: the ...}   (required if another space is built from this one)
---
## Definition

Let $X$ be the set of all subsets of the real line, which has cardinality $2^{\mathfrak{c}}$, and let $p$
be a point not in $X$. The **fortissimo space of cardinality $2^{\mathfrak{c}}$** is the
[fortissimo topology](../../families/fortissimo-spaces/index.md) on $X \cup \{p\}$: every subset of $X$ is
open, and a set containing $p$ is open when its complement is countable.

## Description

Like every uncountable fortissimo space, this space is
[Lindelöf](../../families/fortissimo-spaces/values/lindelof.md),
[zero-dimensional](../../families/fortissimo-spaces/values/zero-dimensional.md),
[almost discrete](../../families/fortissimo-spaces/values/almost-discrete.md) and
[anticompact](../../families/fortissimo-spaces/values/anticompact.md). Adding $p$ to an infinite set does
not change its cardinality, so the space has [cardinality $2^{\mathfrak{c}}$](results/cardinality.md).
By Cantor's theorem this exceeds $\mathfrak{c}$, so the space [does not have cardinality $\mathfrak{c}$](cardinality-c.md), whatever the status of the continuum hypothesis.
