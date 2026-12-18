---
name: The iterated hairy colimit of the closed long ray
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyColimitSpaces.HairyLongRay
  module: TopologyByExample.Spaces.HairyColimitSpaces
forms:
  subject: the iterated hairy colimit of the closed long ray
---
## Definition

Given a compact Hausdorff space $Y$ and a compact Hausdorff pointed space $(F, f_0)$, the *hairy
extension* $H(Y, F, f_0)$ equips $Y \times F$ with the topology in which each punctured fibre
$\{y\} \times (F \setminus \{f_0\})$ is open with its subspace topology from $F$, while basic open
neighbourhoods of $(y, f_0)$ have the form
$$
(\{y\} \times O) \cup ((W \setminus \{y\}) \times F),
$$
where $O \ni f_0$ is open in $F$ and $W \ni y$ is open in $Y$. Starting from the
[closed long ray](../closed-long-ray/index.md) $L^*$ and iterating $Y_0 = L^*$,
$Y_{n+1} = H(Y_n, [0, 1], 0)$ via the closed base embeddings $y \mapsto (y, 0)$, the **iterated
hairy colimit of the closed long ray** is the direct limit
$$
X = \varinjlim_{n \in \mathbb{N}} Y_n
$$
with the colimit topology.

## Description

Each stage $Y_n$ is compact Hausdorff and completely normal, and embeds as a closed nowhere-dense
subspace of $Y_{n+1}$. Consequently $X$ is [$\sigma$-compact](sigma-compact.md),
[Hausdorff](t2.md), [completely normal](completely-normal.md),
[meagre in itself](second-category.md), and [not compact](compact.md). The direct limit preserves
[connectedness](connected.md) and [local connectedness](locally-connected.md). Because the uncountable
closed long ray $L^*$ embeds as a closed retract of $X$, $X$ fails the
[countable chain condition](countable-chain-condition.md), [path connectedness](path-connected.md),
and [countable tightness](countable-tightness.md), while the unit-interval fibres ensure that $X$ is
[not totally path disconnected](totally-path-disconnected.md). Its cardinality is
[continuum](cardinality-c.md).
