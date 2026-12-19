---
name: "Multiplied Cantor tree biconnected set"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamMultiplied.MultipliedPlanar.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamMultiplied.MultipliedPlanar.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamMultiplied.MultipliedPlanar.nontrivial}
lean:
  type: TopologyByExample.LiphamMultiplied.MultipliedPlanar
  module: TopologyByExample.Spaces.LiphamMultipliedWitnesses
forms:
  subject: "the multiplied Cantor tree biconnected set"
---
## Definition

Let $X$ be the
[Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), let
$D \subseteq X$ be its countable dense core, and fix a point
$p \in X \setminus D$.

The space $Y$ is obtained from $X$ by replacing $p$ with a copy $p_n$ for every
$n \in \mathbb{N}$. For $n \in \mathbb{N}$ let $\sigma_n \colon X \to Y$ send $p$
to $p_n$ and fix every other point. A set $U \subseteq Y$ is open if
$\sigma_n^{-1}(U)$ is open in $X$ for every $n$.

The point $p$ is not isolated, since $X$ is a connected T₁ space with more than
one point. Each $\sigma_n$ is an embedding onto an open subset $X_n$ of $Y$,
called a *sheet*. The map $\pi \colon Y \to X$ sending every $p_n$ to $p$ and
fixing the other points is continuous and open. The set $X \setminus \{p\}$ is
common to all sheets and dense in $Y$, and the set of copies
$\{p_n : n \in \mathbb{N}\}$ is closed and discrete.

## Description

One point is replaced by countably many points, no two of which can be
separated. The space remains [second countable](second-countable.md) and
[biconnected](biconnected.md), with
[no dispersion point](has-dispersion-point.md) and a
[countable dispersion set](has-countable-dispersion-set.md), but it is
[not Hausdorff](t2.md) and [not paracompact](paracompact.md).
