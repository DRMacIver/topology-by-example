---
name: 'Compact subsets of a cofinite layer extension'
kind: general
concerns: {operators: [cofinite-layer], properties: [compact]}
status: lean
lean: TopologyByExample.CofiniteLayer.compact_iff
---
## Statement

Let $D$ be any set disjoint from a space $X$ and give $X\cup D$ the
[cofinite layer topology](../operators/cofinite-layer.md) with $D$ as
the added layer. A subset $K$ is compact if and only if $K\cap X$ is
compact in $X$.

## Proof

*From $X$ to the extension.* If $K\cap X$ is compact, it remains so
in the extension. Every subset of $D$ is compact. Indeed, if the subset
is nonempty, one member of an open cover meeting it leaves only finitely
many points to cover. Thus $K$ is the union of two compact sets.

*From the extension to $X$.* If $K$ is compact, its intersection with
the closed subspace $X$ is compact. $\blacksquare$
