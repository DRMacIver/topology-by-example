---
name: Ultrafilter corkscrew tree on a discrete space of size 2^(2^𝔠)
construction: base
lean:
  type: TopologyByExample.UltrafilterCorkscrewTreeLarge.Space
  module: TopologyByExample.Spaces.UltrafilterCorkscrewTreeLarge
---
## Definition

Let $B = \mathcal{P}(\mathcal{P}(\mathbb{R}))$ with the discrete topology, so that $B$ has cardinality $2^{2^{\mathfrak{c}}}$. The space $X$ is obtained by the construction of the [ultrafilter corkscrew tree](../ultrafilter-corkscrew-tree-unit/index.md) with the one-point space $S$ replaced by $B$ throughout. Thus $\iota$ is an inclusion of $B$ in $X$, the apexes are $a_n$ for $n \in \mathbb{N}$, and each $w \in X$ has a half-corkscrew map $c_w : H_{\mathcal{U}} \to X$ with $c_w(a^-) = w$ and $c_w(r_n) = a_n$. A set $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $B$ and $c_w^{-1}(U)$ is open in $H_{\mathcal{U}}$ for every $w \in X$.

## Description

The space is [strongly connected](strongly-connected.md) and [Urysohn](urysohn.md), and its [cardinality exceeds $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
