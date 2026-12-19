---
name: "Multiplied uniform metric bridge tree"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamMultiplied.MultipliedUniformBridge.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamMultiplied.MultipliedUniformBridge.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamMultiplied.MultipliedUniformBridge.nontrivial}
lean:
  type: TopologyByExample.LiphamMultiplied.MultipliedUniformBridge
  module: TopologyByExample.Spaces.LiphamMultipliedWitnesses
forms:
  subject: "the multiplied uniform metric bridge tree"
---
## Definition

Let $X$ be the
[uniform metric bridge tree](../uniform-metric-bridge-tree/index.md), with
apexes indexed by $\omega_1 \times \mathbb{N}$, and fix a point $p$ of $X$ that
is not an apex.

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

The space is [first countable](first-countable.md) and
[biconnected](biconnected.md). It has
[no dispersion point](has-dispersion-point.md), and not even a
[countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not paracompact](paracompact.md),
[not Baire](baire.md) and [not separable](separable.md).
