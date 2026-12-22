---
name: "Single-ultrafilter space with (2^𝔠)⁺ origins"
construction: base
lean:
  type: TopologyByExample.ManyOrigins.X
  module: TopologyByExample.Spaces.ManyOrigins
forms:
  subject: the single-ultrafilter space with $(2^{\mathfrak{c}})^+$ origins
---
## Definition

Take the single-ultrafilter space $\mathbb{N} \cup \{p\}$ associated with a free ultrafilter on $\mathbb{N}$, and split its unique non-isolated point $p$ into an index set $J$ of cardinality $(2^{\mathfrak{c}})^+$. Each point of $\mathbb{N}$ remains isolated, while a basic neighbourhood of the $j$-th origin consists of that origin together with a member of the ultrafilter.

## Description

The space is [separable](separable.md), [totally disconnected](totally-disconnected.md), [anticompact](anticompact.md), and has [KC square](kc-square.md), while having [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
