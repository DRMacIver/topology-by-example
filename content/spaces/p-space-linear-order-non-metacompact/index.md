---
name: Non-metacompact linearly ordered P-space
construction: base
lean:
  type: TopologyByExample.PLotsSpace.PLots
  module: TopologyByExample.Spaces.PLots
---
## Definition

Let $\mathrm{AntiLex}$ be the anti-lexicographically ordered abelian group of finitely supported integer-valued functions on $\omega_1$. Take the lexicographic product $\omega_2 \times_{\mathrm{lex}} (\{\bot\} \cup \mathrm{AntiLex})$, retaining the bottom element $(\alpha, \bot)$ only when $\alpha < \omega_2$ is a limit ordinal of cofinality $\omega_1$, and endow this linear order with the order topology.

## Description

The space is [completely normal](completely-normal.md), [anticompact](anticompact.md) and [sequentially discrete](sequentially-discrete.md), but [not metacompact](metacompact.md).
