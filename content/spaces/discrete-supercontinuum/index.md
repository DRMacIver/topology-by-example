---
name: Discrete double power set of the reals
aliases: []
family: discrete-spaces
hypothesis:
- uncountable
hypothesis_phrase: $X$ is uncountable
order: 6
witness:
  X: TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
witness_proofs:
  uncountable: TopologyByExample.SizeTwoGapResolutions.discreteSuperContinuum_uncountable
example: the double power set $\mathcal{P}(\mathcal{P}(\mathbb{R}))$
example_name: discrete double power set of the reals
construction: base
lean:
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: the discrete double power set of the reals
---
## Definition

The **discrete double power set of the reals** is $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ equipped with the discrete topology, in which every subset is open.

## Description

The space is [discrete](../../families/discrete-spaces/values/discrete.md) and [uncountable](../../families/discrete-spaces/values/uncountable.md), with cardinality $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$, so it does not have [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
