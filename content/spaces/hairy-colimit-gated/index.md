---
name: The iterated hairy colimit of the gated continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyColimitSpaces.HairyGated
  module: TopologyByExample.Spaces.HairyColimitSpaces
forms:
  subject: the iterated hairy colimit of the gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md) with basepoint $o \in G$. Iterating
the hairy extension $Y_0 = G$, $Y_{n+1} = H(Y_n, G, o)$ along the closed base embeddings
$y \mapsto (y, o)$, the **iterated hairy colimit of the gated continuum** is the direct limit
$$
X = \varinjlim_{n \in \mathbb{N}} Y_n.
$$

## Description

Each stage $Y_n$ is compact Hausdorff, connected, locally connected, and sequentially discrete, and
embeds as a closed nowhere-dense subspace of $Y_{n+1}$. Therefore $X$ is
[$\sigma$-compact](sigma-compact.md), [Hausdorff](t2.md), [normal](normal.md),
[meagre in itself](second-category.md), [not compact](compact.md), [connected](connected.md),
[locally connected](locally-connected.md), and
[sequentially discrete](sequentially-discrete.md). The uncountable family of punctured fibres at
stage $1$ shows that $X$ fails the [countable chain condition](countable-chain-condition.md), while
the closed subspace $Y_0 \cong G$ yields a
[copy of $\beta\mathbb{N}$](contains-beta-nat.md) and
[cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md).
