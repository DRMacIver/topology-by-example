---
name: 'Countably infinite powers of free ultrafilters'
family: ultrafilter-powers
hypothesis: [infinite]
hypothesis_phrase: '$J$ is countably infinite'
witness:
  p: '(⟨Filter.hyperfilter ℕ, Filter.hyperfilter_le_cofinite⟩ : TopologyByExample.Canjar.Free)'
  J: 'ℕ'
example: 'the countable product of copies of a free ultrafilter on the naturals'
example_name: 'the countable power of a free ultrafilter'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.CanjarStudy
forms:
  subject: 'a countably infinite power of a free ultrafilter'
---
## Definition

In the [ultrafilter power](../../families/ultrafilter-powers/index.md)
take $J$ countably infinite. For example, take the product over
$\mathbb N$ of copies of the [free ultrafilter in Cantor space](../free-ultrafilter-in-cantor-space/index.md).

## Description

The power is a [Baire space](../../families/ultrafilter-powers/values/baire.md)
with [no dense Čech-complete subspace](../../families/ultrafilter-powers/results/complete-subspaces.md).
It [fails Menger selection](../../families/ultrafilter-powers/values/infinite-not-menger.md)
regardless of $p$. Its [countable dense homogeneity](../../families/ultrafilter-powers/results/cdh.md)
depends precisely on whether $p$ is a $P$-point.
