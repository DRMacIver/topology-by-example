---
name: Dyadic tree with the cofinite filter
family: dyadic-trees
construction: base
hypothesis: [cofinite]
order: 1
witness: {F: '(Filter.cofinite : Filter ℕ)'}
witness_proofs: {cofinite: rfl}
example: 'the cofinite filter on $\mathbb N$'
example_name: the cofinite dyadic tree
lean:
  module: TopologyByExample.Spaces.DyadicCofinite
forms:
  subject: the cofinite dyadic tree
---
## Definition

Use the cofinite filter in the [dyadic tree](../../families/dyadic-trees/index.md).
At each point on a line an open neighbourhood must contain all three
children for all but finitely many labels.

## Description

The space is [sequential](../../families/dyadic-trees/values/sequential.md).
The grandchildren of the origin show why it fails to be
[Fréchet–Urysohn](../../families/dyadic-trees/values/frechet-urysohn.md).
