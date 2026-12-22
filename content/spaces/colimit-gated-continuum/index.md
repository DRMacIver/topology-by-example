---
name: The colimit power of the gated continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBetaFan.ColimitGated
  module: TopologyByExample.Spaces.GatedBetaFan
forms:
  subject: the colimit power of the gated continuum
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md) with basepoint $o \in G$. For each
$n \in \mathbb{N}$, identify $G^n$ with the subset $X_n$ of sequences $f : \mathbb{N} \to G$
satisfying $f(k) = o$ for all $k \ge n$. The **colimit power of the gated continuum** is the direct
limit
$$
X = \varinjlim_{n \in \mathbb{N}} G^n = \bigcup_{n \in \mathbb{N}} X_n,
$$
where a subset $U \subseteq X$ is open if and only if $U \cap X_n$ is open in $G^n$ for every $n$.

## Description

Each finite power $G^n$ embeds as a closed compact nowhere-dense subspace of $X$, so $X$ is
[$\sigma$-compact](sigma-compact.md), [Hausdorff](t2.md), [normal](normal.md),
[meagre in itself](second-category.md), and [not compact](compact.md). The direct-limit topology
preserves [separability](separable.md), [connectedness](connected.md), and
[local connectedness](locally-connected.md). Because every compact subset of $X$ lies in some finite
stage $X_n$ and $G^n$ is sequentially discrete, $X$ is
[sequentially discrete](sequentially-discrete.md); it also
[contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md) and has
[cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md).
