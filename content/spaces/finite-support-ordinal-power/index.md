---
name: Finite-support power of the closed ordinal interval
aliases: ['$\sigma(\omega_1+1)^\omega$']
cross_ids:
  pi-base: S000181
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportOrdinalPower.Space
  module: TopologyByExample.Spaces.FiniteSupportOrdinalPower
forms:
  subject: the finite-support power of the closed ordinal interval
references:
  - {source: pi-base, locator: S000181}
---
## Definition

Give the [closed ordinal interval](../omega-one-plus-one/index.md) $[0, \omega_1]$ its order topology. The **finite-support power of the closed ordinal interval** is the subspace $X$ of the countable product $[0, \omega_1]^{\mathbb{N}}$ consisting of those sequences $x$ for which $x(i) \ne 0$ at only finitely many indices $i \in \mathbb{N}$ (equivalently, those for which there exists $n \in \mathbb{N}$ with $x(i) = 0$ for all $i \ge n$).

## Description

The space $X$ is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md), and [σ-compact](sigma-compact.md): the subspaces supported on the first $n$ coordinates form a countable compact cover. Each such stage has empty interior, so $X$ is [meagre in itself](second-category.md). The space has [cardinality $\aleph_1$](results/cardinality.md), is [not completely normal](completely-normal.md), [fails the countable chain condition](countable-chain-condition.md), and is [not sequential](sequential.md), [not sequentially discrete](sequentially-discrete.md), and [not submetrizable](submetrizable.md). The [first zero coordinate](results/first-zero.md) defines a continuous surjection from $X$ onto the discrete natural numbers.
