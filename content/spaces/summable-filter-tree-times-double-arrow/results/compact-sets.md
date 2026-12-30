---
name: Compact subsets lie over finitely many words
status: lean
lean: TopologyByExample.SummableArrow.finite_support
order: 1
---
## Statement

Every compact subset of $T\times D$ is contained in a compact set of the form $F\times D$ for a finite set $F$ of words.

## Proof

The projection of a compact set to $T$ is compact, hence finite since the [tree](../../summable-filter-tree/index.md) is countable and [sequentially discrete](../../summable-filter-tree/sequentially-discrete.md). Indeed, an infinite countable compact Hausdorff subspace would be metrizable and contain a nontrivial convergent sequence. The product of the finite projection with the compact double arrow is compact. $\blacksquare$
