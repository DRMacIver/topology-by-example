---
name: The iterated hairy colimit of the closed ordinal space with Cantor fibres
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HairyColimitSpaces.HairyOmegaOneCantor
  module: TopologyByExample.Spaces.HairyColimitSpaces
forms:
  subject: the iterated hairy colimit of the closed ordinal space with Cantor fibres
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
[closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md) and taking $F = 2^{\mathbb{N}}$
to be the [Cantor set](../cantor-set/index.md) with basepoint $0 = (0, 0, \dots)$, iterate
$Y_0 = [0, \omega_1]$ and $Y_{n+1} = H(Y_n, 2^{\mathbb{N}}, 0)$ via the closed base embeddings
$y \mapsto (y, 0)$. The **iterated hairy colimit of $[0, \omega_1]$ with Cantor fibres** is the direct
limit
$$
X = \varinjlim_{n \in \mathbb{N}} Y_n
$$
with the colimit topology.

## Description

Each stage $Y_n$ is compact Hausdorff, completely normal, and zero-dimensional, and embeds as a closed
nowhere-dense subspace of $Y_{n+1}$. Consequently $X$ is [$\sigma$-compact](sigma-compact.md),
[Hausdorff](t2.md), [completely normal](completely-normal.md),
[zero-dimensional](zero-dimensional.md), [meagre in itself](second-category.md), and
[not compact](compact.md). Because the uncountable base $[0, \omega_1]$ embeds as a closed retract of
$X$, $X$ fails both the [countable chain condition](countable-chain-condition.md) and
[countable tightness](countable-tightness.md). Its cardinality is [continuum](cardinality-c.md).
