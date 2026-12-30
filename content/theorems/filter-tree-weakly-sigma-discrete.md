---
name: The levels of a filter tree witness weak σ-discreteness
kind: general
concerns: {properties: [weakly-sigma-discrete, sigma-discrete]}
status: lean
lean: TopologyByExample.FilterTree.weakly_sigma_discrete
---
## Statement

Every [filter tree](filter-tree-monotonically-normal.md) is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Let $D_n$ consist of the words of length $n$. The cone at a word
meets its own level only at that word. Moreover the union of the
levels below $n$ is closed because every word of length at least
$n$ has a cone of words of length at least $n$. $\blacksquare$
