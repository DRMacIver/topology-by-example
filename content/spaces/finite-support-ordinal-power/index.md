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

Give the [closed ordinal interval](../omega-one-plus-one/index.md)
$[0,\omega_1]$ its order topology. Let $X$ be the subspace of the countable
product $[0,\omega_1]^{\mathbb N}$ consisting of those sequences $x$ for
which $x(i)\ne 0$ at only finitely many indices $i$. Equivalently, there
is an $n$ such that $x(i)=0$ for all $i\ge n$.

## Description

The subspaces supported on the first $n$ coordinates form a countable
[compact cover](sigma-compact.md). Each has empty interior, so $X$ is
[meagre in itself](second-category.md). The first coordinate exhibits
the closed ordinal interval as a retract, and $X$ is
[not sequential](sequential.md). The [first zero coordinate](results/first-zero.md)
defines a continuous surjection onto the discrete natural numbers.
