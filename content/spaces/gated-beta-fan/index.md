---
name: The gated βℕ-fan
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedBetaFan.Space
  module: TopologyByExample.Spaces.GatedBetaFan
forms:
  subject: the gated βℕ-fan
---
## Definition

Let $G$ be the [gated continuum](../gated-continuum/index.md), fix a basepoint $o \in G$, and
let $\beta\mathbb{N}$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-compactification-of-the-integers/index.md).
The **gated $\beta\mathbb{N}$-fan** is the quotient space
$$
X = (G \times \beta\mathbb{N}) / (\{o\} \times \beta\mathbb{N})
$$
obtained by collapsing the closed subset $\{o\} \times \beta\mathbb{N}$ to a single apex point.

## Description

As a quotient of the compact separable space $G \times \beta\mathbb{N}$ by a single closed subset,
$X$ is [compact](compact.md), [Hausdorff](t2.md), and [separable](separable.md). Every copy of $G$
passes through the apex, so $X$ is [connected](connected.md), while the open complement of the apex
is homeomorphic to $(G \setminus \{o\}) \times \beta\mathbb{N}$, causing $X$ to fail
[local connectedness](locally-connected.md) at every point over a non-principal ultrafilter. Because
both $G$ and $\beta\mathbb{N}$ are [sequentially discrete](sequentially-discrete.md), $X$ is
sequentially discrete as well, has [cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md), and
[contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md).
