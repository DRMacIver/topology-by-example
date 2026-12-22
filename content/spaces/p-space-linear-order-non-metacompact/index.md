---
name: Non-metacompact linearly ordered P-space
construction: base
lean:
  type: TopologyByExample.PLotsSpace.PLots
  module: TopologyByExample.Spaces.PLots
---
## Definition

Let $\mathrm{AntiLex}$ be the anti-lexicographically ordered abelian group of finitely supported integer-valued functions on $\omega_1$. Take the lexicographic product $\omega_2 \times_{\mathrm{lex}} (\{\bot\} \cup \mathrm{AntiLex})$, retaining the bottom element $(\alpha, \bot)$ only when $\alpha < \omega_2$ is a limit ordinal of cofinality $\omega_1$, and endow this linear order with the order topology.

## Properties

As a linearly ordered topological space, $X$ is completely normal. Every point is either isolated or has a neighbourhood base of clopen intervals closed under countable intersections, so $X$ is a $P$-space (hence anticompact and sequentially discrete). However, by a pressing-down argument on the stationary set of ordinals of cofinality $\omega_1$ in $\omega_2$, $X$ is not metacompact.
