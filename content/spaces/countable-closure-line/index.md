---
name: "Real line with countable-closure deletions"
construction: base
lean:
  type: TopologyByExample.CountableClosureLine.RefinedLine
  module: TopologyByExample.Spaces.CountableClosureLine
forms:
  subject: the real line with countable-closure deletions
---
## Definition

Equip $\mathbb{R}$ with the topology in which a set $W \subseteq \mathbb{R}$ is open if every $x \in W$ has a Euclidean open neighbourhood $U$ and a subset $D \subseteq \mathbb{R}$ with $x \notin D$ and Euclidean closure $\overline{D}$ countable such that $U \setminus D \subseteq W$.

## Description

This topology strictly refines the Euclidean topology on $\mathbb{R}$. It has [cardinality $\mathfrak{c}$](cardinality-c.md), is [connected](connected.md), [hereditarily separable](hereditarily-separable.md), [countably tight](countable-tightness.md), and [sequentially discrete](sequentially-discrete.md).
