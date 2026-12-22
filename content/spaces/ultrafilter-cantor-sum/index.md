---
name: "Ultrafilter-glued sum of ℕ and the Cantor space"
construction: base
lean:
  type: TopologyByExample.UltrafilterCantorSum.Space
  module: TopologyByExample.Spaces.UltrafilterCantorSum
forms:
  subject: the ultrafilter-glued sum of $\mathbb{N}$ and the Cantor space
---
## Definition

Fix a free ultrafilter $\mathcal{U}$ on $\mathbb{N}$ and take the disjoint union $\mathbb{N} \sqcup \{0, 1\}^{\mathbb{N}}$. A subset $U$ is open if $U \cap \{0, 1\}^{\mathbb{N}}$ is open in the Cantor space and, whenever $U$ meets $\{0, 1\}^{\mathbb{N}}$, its intersection $U \cap \mathbb{N}$ belongs to $\mathcal{U}$.

## Description

The space is [extremally disconnected](extremally-disconnected.md) and [totally disconnected](totally-disconnected.md), yet [not sequentially discrete](sequentially-discrete.md).
