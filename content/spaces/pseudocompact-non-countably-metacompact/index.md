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

## Properties

As a subspace of the zero-dimensional Hausdorff product $K \times [0, \omega_1]$, $X$ is zero-dimensional and Hausdorff (hence completely regular). The dense subspace $K \times [0, \omega_1)$ is a product of a compact space with $[0, \omega_1)$, so every continuous real-valued function on $X$ is bounded on $K \times [0, \omega_1)$ and therefore on $X$; thus $X$ is pseudocompact. On the other hand, $Z \times \{\omega_1\}$ is a closed subspace homeomorphic to $Z$, and since $Z$ is normal and not countably paracompact it is not countably metacompact, whence $X$ is not countably metacompact.
