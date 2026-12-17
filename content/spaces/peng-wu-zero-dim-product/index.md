---
name: Zero-dimensional meagre Peng–Wu product
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PengWuZeroDim.Space
  module: TopologyByExample.Spaces.PengWuZeroDim
forms:
  subject: the zero-dimensional meagre Peng–Wu product
---
## Definition

Let $G \subseteq \mathbb{R}^{\omega_1}$ be the [Peng–Wu group](../peng-wu-group/index.md), and let $\mathbb{Q}^{\mathbb{N}}$ be the countable product of the [rationals](../rationals/index.md) with the product topology. The **zero-dimensional meagre Peng–Wu product** is the product topological group
$$X = G \times \mathbb{Q}^{\mathbb{N}}.$$

## Description

Because every coordinate projection of $G$ is an additive subgroup of $\mathbb{R}$ avoiding $1$, each coordinate image is [zero-dimensional](zero-dimensional.md), and hence $X$ is a [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) [topological group](admits-topological-group-structure.md) of [cardinality $\mathfrak{c}$](cardinality-c.md). Since $\mathbb{Q}^{\mathbb{N}}$ is second-countable and embeds into $\mathbb{R}^{\mathbb{N}}$, $X$ is [hereditarily Lindelöf](hereditarily-lindelof.md) and [Fréchet–Urysohn](frechet-urysohn.md), while inheriting [non-separability](separable.md) from $G$ and both [first category](second-category.md) and [non-$\sigma$-compactness](sigma-compact.md) from $\mathbb{Q}^{\mathbb{N}}$.
