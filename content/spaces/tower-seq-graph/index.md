---
name: Dense graph on the sequentially approached tower compactum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TowerSeqGraph.Space
  module: TopologyByExample.Spaces.TowerSeqGraph
forms:
  subject: the dense graph on the sequentially approached tower compactum
---
## Definition

Let $M$ be the open subspace of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md) formed by the natural numbers together with the first $\omega_1$ ordinal levels, let $B = (M \sqcup \mathbb{N})^*$ be the one-point compactification of $M \sqcup \mathbb{N}$, and let $S \subseteq B$ be the countable dense subset consisting of the natural-number points of $M$ together with the disjoint copy of $\mathbb{N}$. The **dense graph on the sequentially approached tower compactum** is the graph obtained by joining every ordered pair of distinct points of $S$ with countably many open real-line edges, giving each vertex neighbourhood tubes over open subsets of $B$ that contain all internal edges and uniform tails of external edges.

## Description

Because $M$ is first-countable with $\mathbb{N}$ dense and the extra copy of $\mathbb{N}$ converges to $\infty$ in $B$, every point of $B$ is the limit of a sequence in $S$. Consequently, the graph is [Hausdorff](t2.md), [regular](regular.md), [$\sigma$-compact](sigma-compact.md), [separable](separable.md), [connected](connected.md), [locally path-connected](locally-path-connected.md), of [second category](second-category.md), of [cardinality $\mathfrak{c}$](cardinality-c.md), and has a [countable dispersion set](has-countable-dispersion-set.md). Because $B$ embeds as a closed subspace and every countable set of ordinal indices has compact closure in $M$ avoiding $\infty$, the space fails [countable tightness](countable-tightness.md).
