---
name: 'Finite powers of ultrafilters extending the iterated cofinite filter'
family: ultrafilter-powers
hypothesis: [finite, grid]
hypothesis_phrase: '$J$ is finite and $p$ contains the iterated cofinite filter'
witness:
  p: 'TopologyByExample.Canjar.grid'
  J: 'Fin 2'
witness_proofs:
  grid: 'TopologyByExample.Canjar.grid_large'
example: 'the square of an ultrafilter extending the iterated cofinite filter'
example_name: 'an ultrafilter square on the grid'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.CanjarStudy
forms:
  subject: 'a nonempty finite power of an ultrafilter extending the iterated cofinite filter'
---
## Definition

In the [ultrafilter power](../../families/ultrafilter-powers/index.md)
let $J$ be finite and nonempty. Take $p$ on $\mathbb N\times\mathbb N$
containing every set cofinite on all but finitely many vertical lines.
Such sets [generate a proper filter](../../families/ultrafilter-powers/results/grid.md),
so an extension to an ultrafilter exists. It is free since it contains
every cofinite set. For example, take the square of such an ultrafilter.

## Description

The [vertical tails](../../families/ultrafilter-powers/results/grid-obstruction.md)
rule out the $P$-point condition. Thus the power is
[Baire](../../families/ultrafilter-powers/values/baire.md)
and [strongly locally homogeneous](../../families/ultrafilter-powers/values/strongly-locally-homogeneous.md),
yet it [fails countable dense homogeneity](../../families/ultrafilter-powers/values/not-cdh.md).
The [grid covers](../../families/ultrafilter-powers/results/windows.md)
also prevent [Menger selection](../../families/ultrafilter-powers/values/not-menger.md).
