---
name: 'Every compact subset lies over finitely many words'
status: lean
lean: TopologyByExample.SummableArrow.finite_support
order: 1
---
## Statement

Let $T$ be the [tree of the summable ideal](../../summable-filter-tree/index.md), whose points are finite words, and let $D$ be the [double arrow space](../../double-arrow/index.md). Every compact subset of the [product](../index.md) $T\times D$ is contained in a compact set of the form $F\times D$ for a finite set $F$ of words.

## Proof

The projection of a compact set to $T$ is compact, hence finite since $T$ is Hausdorff, [countable](../../summable-filter-tree/countable.md) and [sequentially discrete](../../summable-filter-tree/sequentially-discrete.md). Indeed, an infinite compact subspace would be countable and Hausdorff, hence metrizable, and would contain a nontrivial convergent sequence. The product of the finite projection with the compact double arrow is compact. $\blacksquare$
