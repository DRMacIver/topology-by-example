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

Attach a copy of the free-ultrafilter topology on $\mathbb{N}$ to the entire doubled ultrafilter space $D$: on $\mathbb{N} \sqcup D$, a set $U$ is open if $U \cap D$ is open in $D$ and, whenever $U$ is nonempty, $U \cap \mathbb{N}$ belongs to the fixed free ultrafilter on $\mathbb{N}$.

## Description

The space is [hyperconnected](hyperconnected.md), [biconnected](biconnected.md), [sequentially discrete](sequentially-discrete.md), and of [weight at most $\mathfrak{c}$](weight-at-most-c.md), yet is [not coherent](coherent.md) and [not of second category](second-category.md).
