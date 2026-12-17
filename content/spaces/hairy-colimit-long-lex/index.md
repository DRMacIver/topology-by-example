---
name: The iterated hairy colimit of the closed long lexicographic ray
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyColimitSpaces.HairyLongLex
  module: TopologyByExample.Spaces.HairyColimitSpaces
forms:
  subject: the iterated hairy colimit of the closed long lexicographic ray
---
## Definition

Let $K$ be the [closed long lexicographic ray](../closed-long-lexicographic-ray/index.md) with
greatest element $\top$. Iterating the hairy extension $Y_0 = K$, $Y_{n+1} = H(Y_n, K, \top)$
along the closed base embeddings $y \mapsto (y, \top)$ (where punctured fibres
$\{y\} \times (K \setminus \{\top\})$ are open and basic neighbourhoods of $(y, \top)$ take a
neighbourhood of $\top$ in $\{y\} \times K$ together with full fibres over a punctured neighbourhood
of $y$), the **iterated hairy colimit of the closed long lexicographic ray** is the direct limit
$$
X = \varinjlim_{n \in \mathbb{N}} Y_n.
$$

## Description

Because $K$ is a compact, connected, locally connected, completely normal, totally path-disconnected
linear continuum of cardinality $\mathfrak{c}$ with non-isolated point $\top$, every stage $Y_n$
inherits these properties and embeds as a closed nowhere-dense subspace of $Y_{n+1}$. Thus $X$ is
[$\sigma$-compact](sigma-compact.md), [Hausdorff](t2.md),
[completely normal](completely-normal.md), [meagre in itself](second-category.md),
[not compact](compact.md), [connected](connected.md), [locally connected](locally-connected.md),
and [totally path disconnected](totally-path-disconnected.md), of
[cardinality $\mathfrak{c}$](cardinality-c.md). It fails both the
[countable chain condition](countable-chain-condition.md) and
[countable tightness](countable-tightness.md).
