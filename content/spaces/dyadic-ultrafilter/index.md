---
name: Dyadic tree with a free ultrafilter
family: dyadic-trees
construction: base
hypothesis: [ultra]
order: 2
witness: {F: '(Filter.hyperfilter ℕ).toFilter'}
witness_proofs: {ultra: '⟨Filter.hyperfilter ℕ, rfl⟩'}
example: 'a free ultrafilter on $\mathbb N$'
example_name: the ultrafilter dyadic tree
lean:
  module: TopologyByExample.Spaces.DyadicCompact
forms:
  subject: a dyadic tree with a free ultrafilter
---
## Definition

Use a free ultrafilter in the [dyadic tree](../../families/dyadic-trees/index.md).
At each point on a line the labels for which an open neighbourhood
contains all three children must form a member of this ultrafilter.

## Description

Every compact subspace is
[closed and Hausdorff](../../families/dyadic-trees/values/kc-square.md),
although the space itself
[fails Hausdorff separation](../../families/dyadic-trees/values/t2.md).
Only the tip can be the limit of a sequence of distinct points.
