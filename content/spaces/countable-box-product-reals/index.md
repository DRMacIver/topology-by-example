---
name: Countable box product of the reals
cross_ids:
  pi-base: S000107
  steen-seebach: [109]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BoxRealPower.Space
  module: TopologyByExample.Spaces.BoxRealPower
references:
  - {source: pi-base, locator: S000107}
forms:
  subject: the countable box product of the reals
---
## Definition

The **countable box product of the reals** is the set $X = \mathbb{R}^{\mathbb{N}}$ of all real
sequences $x = (x(n))_{n \in \mathbb{N}}$, equipped with the *[box topology](../../glossary/box-topology.md)*: a base consists of all
boxes
$$\prod_{n \in \mathbb{N}} U_n,$$
where each $U_n$ is open in $\mathbb{R}$ (with the Euclidean topology). These sets form a base
because the intersection of two boxes $\prod_{n \in \mathbb{N}} U_n$ and
$\prod_{n \in \mathbb{N}} V_n$ is the box $\prod_{n \in \mathbb{N}} (U_n \cap V_n)$. Unlike the
ordinary product topology, infinitely many coordinates may be restricted simultaneously.

## Description

The countable box product of the reals is [completely regular](completely-regular.md),
[submetrizable](submetrizable.md), and [a Baire space](baire.md), of
[cardinality $\mathfrak{c}$](cardinality-c.md). It is [not first countable](first-countable.md),
[not weakly locally compact](weakly-locally-compact.md), and [not pseudocompact](pseudocompact.md).
It has a [closed discrete subset of cardinality $\mathfrak{c}$](closed-discrete-continuum.md), does
[not satisfy the countable chain condition](countable-chain-condition.md), and is
[not completely normal](completely-normal.md), with an
[explicit nonnormal subspace](results/nonnormal-subspace.md). The space is [not connected](connected.md) and
[not locally connected](locally-connected.md), yet
[not totally path disconnected](totally-path-disconnected.md).

Under the [continuum hypothesis](../../axioms/ch.md) the space is
[paracompact](results/paracompact-under-ch.md), whereas whether it is [normal](normal.md) or
[paracompact](paracompact.md) in ZFC is an
[open problem](../../problems/real-box-normality.md).
