---
name: 'Sequential refinement of the thin bridge product over $\sigma(2^{\mathbb{R}})$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamThin.ThinRefinement.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamThin.ThinRefinement.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamThin.ThinRefinement.nontrivial}
lean:
  type: TopologyByExample.LiphamThin.ThinRefinement
  module: TopologyByExample.Spaces.LiphamThinProductWitnesses
forms:
  subject: 'the sequential refinement of the thin bridge product over $\sigma(2^{\mathbb{R}})$'
---
## Definition

Let $Z$ be the [thin bridge product over $\sigma(2^{\mathbb R})$](../thin-bridge-product-sigma-reals/index.md): the quotient of $C\times\Sigma$, where $C$ is the [thin bridge tree](../thin-bridge-tree/index.md) and $\Sigma$ the [$\sigma$-product of $2^{\mathbb R}$](../sigma-product-cantor-cube-reals/index.md), that collapses $\{a\}\times\Sigma$ to a point for each apex $a$ of $C$. Write $(c,F)$ for the image in $Z$ of a point of $C\times\Sigma$, where $F\subseteq\mathbb R$ is finite.

Fix a point $c_0\in C$ that is not an apex. Let $p=(c_0,\emptyset)$, let $s_n=(c_0,\{n\})$ for $n\in\mathbb N$, and let $S=\{s_n : n\in\mathbb N\}$. The points $s_n$ are distinct and converge to $p$ in $Z$, because $\{n\}\to\emptyset$ in $\Sigma$.

The space $X$ has the same points as $Z$. A set $U\subseteq X$ is open if it is a neighbourhood in $Z$ of each of its points other than $p$ and, when $p\in U$, there is a neighbourhood $V$ of $p$ in $Z$ with $V\setminus S\subseteq U$. So the neighbourhoods of the points other than $p$ are those of $Z$, and the sets $V\setminus S$ form a neighbourhood base at $p$. The topology is finer than that of $Z$, and $S$ is closed in $X$.

## Description

The space is [Hausdorff](t2.md) and [Lindelöf](lindelof.md) but [not regular](regular.md), and so neither [normal](normal.md), [perfectly normal](perfectly-normal.md) nor [paracompact](paracompact.md). It has the same connected subsets as $Z$, so it is [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md) but a [countable dispersion set](has-countable-dispersion-set.md). It is neither [first countable](first-countable.md), [separable](separable.md), [σ-compact](sigma-compact.md), [a Baire space](baire.md), [locally connected](locally-connected.md) nor [homogeneous](homogeneous.md). So a Lindelöf Hausdorff biconnected space need not be regular.
