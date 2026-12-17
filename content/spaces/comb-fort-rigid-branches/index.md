---
name: First comb Fort space with rigid tree branches
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CombFortRigid.Space
  module: TopologyByExample.Spaces.CombFortRigid
forms:
  subject: the first comb Fort space with rigid tree branches
---
## Definition

Let $X_1 = \{0, 1\}^{\mathbb{N}}$ carry the tall family $\mathcal{H}_1$ of admissible subsets from
the [first comb Fort space](../comb-fort-one/index.md), and let $H$ be the countable
[rigid tree layer](../rigid-tree-layer/index.md). Form the set
$$
X = \{p\} \cup (X_1 \times H)
$$
where each branch $\{x\} \times H$ ($x \in X_1$) is open with its topology from $H$, while a subset
$U \ni p$ is open if and only if each slice $\{y \in H : (x, y) \in U\}$ is open in $H$ and the set
$\{x \in X_1 : (\{x\} \times H) \not\subseteq U\}$ is a finite union of members of $\mathcal{H}_1$.

## Description

Each branch $\{x\} \times H$ is clopen in $X$, and basic neighbourhoods of $p$ are clopen and omit
only countably many branches. Thus $X$ is [Hausdorff](t2.md),
[zero-dimensional](zero-dimensional.md), [Lindelöf](lindelof.md), and
[completely normal](completely-normal.md), while the $\mathfrak{c}$ pairwise disjoint open branches
witness that $X$ fails both the [countable chain condition](countable-chain-condition.md) and
[perfect normality](perfectly-normal.md). Countable tightness of the first comb Fort space lifts to
[countable tightness](countable-tightness.md) of $X$, and projecting onto the first comb Fort space
shows that every compact subset meets finitely many branches and is therefore finite
([anticompact](anticompact.md)). Because $H$ is countable with no isolated points, the horizontal
slices $\{p\} \cup (X_1 \times \{y\})$ ($y \in H$) are closed and nowhere dense, so $X$ is
[meagre in itself](second-category.md). Its cardinality is [continuum](cardinality-c.md).
