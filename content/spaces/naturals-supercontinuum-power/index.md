---
name: Product of $2^{\mathfrak c}$ discrete copies of the naturals
aliases: [Supercontinuum power of the naturals]
cross_ids:
  steen-seebach: [103]
  pi-base: S000222
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NaturalsSupercontinuumPower
  module: TopologyByExample.Spaces.NaturalsSupercontinuumPower
forms:
  subject: the supercontinuum power of the naturals
references:
  - {source: steen-seebach-2e, locator: 'Example 103, pp. 123–124'}
  - {source: pi-base, locator: S000222}
---
## Definition

Let $I = [0, 1]$ and $J = \mathcal{P}(I)$, an index set of cardinality $2^{\mathfrak{c}}$. The **supercontinuum power of the naturals** is the product $\mathbb{N}^J$ with the product topology, where each factor $\mathbb{N}$ carries the discrete topology. A *basic cylinder* is a set of the form
$$
\{f \in \mathbb{N}^J : f(A) = n_A \text{ for all } A \in F\},
$$
where $F \subseteq J$ is finite and $n_A \in \mathbb{N}$ for each $A \in F$; these basic cylinders form a base of clopen sets for the product topology.

## Description

This space is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and [Baire](baire.md), and satisfies the [countable chain condition](countable-chain-condition.md). Its [cardinality](results/cardinality.md) is $2^{2^{\mathfrak{c}}}$, which exceeds $2^{\mathfrak{c}}$, so by the [cardinal bound for separable Hausdorff spaces](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md) it is not separable. It contains the [continuum power of the discrete naturals](../naturals-continuum-power/index.md) as a [closed subspace](results/closed-smaller-power.md), from which it inherits being [not normal](normal.md) and [not first countable](first-countable.md). It is also [not countably metacompact](countably-metacompact.md), [not weakly locally compact](weakly-locally-compact.md) and [not pseudocompact](pseudocompact.md).
