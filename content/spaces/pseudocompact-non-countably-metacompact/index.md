---
name: Zero-dimensional pseudocompact non-countably-metacompact space
construction: base
lean:
  type: TopologyByExample.PseudocompactNonCountablyMetacompact.Space
  module: TopologyByExample.Spaces.PseudocompactNonCountablyMetacompact
---
## Definition

Let $Z$ be Rudin's Dowker space and let $K = \{0, 1\}^{\mathrm{Clopen}(Z)}$ be the Cantor cube indexed by the clopen subsets of $Z$. Identifying $Z$ with its image under the canonical clopen-evaluation embedding into $K$, define $X$ as the subspace
$$
X = (K \times [0, \omega_1)) \cup (Z \times \{\omega_1\}) \subseteq K \times [0, \omega_1].
$$

## Description

The space is [zero-dimensional](zero-dimensional.md), [Hausdorff](t2.md) and [pseudocompact](pseudocompact.md), but [not countably metacompact](countably-metacompact.md).
