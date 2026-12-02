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

Let $K$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md), with minimum $m$ and maximum $M$, and put $B=K\setminus\{M\}$. Let $\omega_1$ be the set of all countable ordinals. Order $L=\omega_1\times B$ lexicographically: $(\alpha,x)<(\beta,y)$ if $\alpha<\beta$, or if $\alpha=\beta$ and $x<y$. Include the first point $(0,m)$. Let $L^*=L\cup\{\infty\}$, where $\infty$ is larger than every point of $L$. Both factors carry their order topologies. The space is the product $L\times L^*$.

## Description

This product is [connected](connected.md), [locally connected](locally-connected.md) and [completely regular](completely-regular.md), and [every path is constant](totally-path-disconnected.md). It is [countably compact](omega-bounded.md) but [not normal](normal.md): the block minima give a closed copy of the ordinal product $\omega_1\times(\omega_1+1)$. It is also [not biconnected](biconnected.md). It is [not first countable](first-countable.md) and [does not satisfy the countable chain condition](countable-chain-condition.md), so it is [not separable](../../theorems/separable-implies-countable-chain-condition.md). It is [weakly locally compact](weakly-locally-compact.md) and [sequentially compact](sequentially-compact.md), and has [cardinality $\mathfrak{c}$](cardinality-c.md).
