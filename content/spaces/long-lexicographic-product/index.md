---
name: Long lexicographic product
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongLexicographicProduct
  module: TopologyByExample.Spaces.LongLexicographicProduct
forms:
  subject: the long lexicographic product
---
## Definition

Let $K$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md), with least element $m$ and greatest element $M$, and set $B = K \setminus \{M\}$. Let $\omega_1$ be the set of all countable ordinals, and order $L = \omega_1 \times B$ lexicographically: $(\alpha, x) < (\beta, y)$ if $\alpha < \beta$, or if $\alpha = \beta$ and $x < y$. For each $\alpha < \omega_1$, call $\{\alpha\} \times B$ the *$\alpha$-th block*, with least element $(\alpha, m)$. Let $L^* = L \cup \{\infty\}$, extending the order by placing $\infty$ above every point of $L$. Equip both $L$ and $L^*$ with their order topologies. The space is the product $L \times L^*$ with the product topology.

## Description

This product is [connected](connected.md), [locally connected](locally-connected.md), and [completely regular](completely-regular.md), and [every path is constant](totally-path-disconnected.md). It is [ω-bounded](omega-bounded.md) (and hence countably compact), [weakly locally compact](weakly-locally-compact.md), and [sequentially compact](sequentially-compact.md), yet [not normal](normal.md): the block minima $(\alpha, m)$ yield a closed copy of the [non-normal](../omega-one-times-successor/normal.md) ordinal product $\omega_1 \times (\omega_1 + 1)$. It is also [not biconnected](biconnected.md), [not first countable](first-countable.md), and [does not satisfy the countable chain condition](countable-chain-condition.md), so it is not separable, since [separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). It has [cardinality $\mathfrak{c}$](cardinality-c.md).
