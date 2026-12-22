---
name: "Ultrafilter-capped doubled ultrafilter space"
construction: base
lean:
  type: TopologyByExample.UltrafilterCoherence.X
  module: TopologyByExample.Spaces.UltrafilterCoherence
forms:
  subject: the ultrafilter-capped doubled ultrafilter space
---
## Definition

Let $D$ be the [space obtained from $\beta\mathbb{N}$ by doubling a free ultrafilter](../double-ultrafilter/index.md), and fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$, that is, an [ultrafilter](../../glossary/filter-and-ultrafilter.md) containing every cofinite set. The underlying set is $\mathbb{N} \sqcup D$. A set $U$ is open if $U \cap D$ is open in $D$ and either $U$ is empty or $U \cap \mathbb{N}$ belongs to $\mathcal{U}$.

## Description

The space is [hyperconnected](hyperconnected.md), [biconnected](biconnected.md), [sequentially discrete](sequentially-discrete.md), and of [weight at most $\mathfrak{c}$](weight-at-most-c.md), yet is [not coherent](coherent.md) and [not of second category](second-category.md).
