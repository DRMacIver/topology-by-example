---
name: 'Multiplied thin bridge product over $\sigma(2^{\mathbb{R}})$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamThin.MultipliedThin.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamThin.MultipliedThin.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamThin.MultipliedThin.nontrivial}
lean:
  type: TopologyByExample.LiphamThin.MultipliedThin
  module: TopologyByExample.Spaces.LiphamThinProductWitnesses
forms:
  subject: 'the multiplied thin bridge product over $\sigma(2^{\mathbb{R}})$'
---
## Definition

Let $X$ be the
[thin bridge product over the σ-product](../thin-bridge-product-sigma-reals/index.md):
the quotient of $C \times \Sigma$, where $C$ is the
[thin bridge tree](../thin-bridge-tree/index.md), $P \subseteq C$ is its
countable set of apexes, and $\Sigma \subseteq 2^{\mathbb{R}}$ is the set of
points with finitely many nonzero coordinates, obtained by collapsing
$\{a\} \times \Sigma$ to a point for every $a \in P$. Let $D \subseteq X$ be the
countable set of these points, and fix $p \in X \setminus D$.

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

The space is [Lindelöf](lindelof.md) and [biconnected](biconnected.md), with
[no dispersion point](has-dispersion-point.md) and a
[countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not paracompact](paracompact.md),
[not first countable](first-countable.md), [not separable](separable.md),
[not σ-compact](sigma-compact.md) and [not Baire](baire.md).
