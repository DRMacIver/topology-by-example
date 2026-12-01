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

Let $I=[0,1]$ and $J=\mathcal P(I)$. The space is $\mathbb N^J$ with the product
topology, where each factor $\mathbb N$ is discrete. A basic neighbourhood
prescribes values at finitely many coordinates. The index set has cardinality
$2^{\mathfrak c}$.

## Description

This space satisfies the [countable chain condition](countable-chain-condition.md)
and is [Baire](baire.md). Its [cardinality](results/cardinality.md) is
$2^{2^{\mathfrak c}}$, so the [separable Hausdorff cardinal bound](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md)
shows that it is not separable. It contains the continuum power of the naturals
as a [closed subspace](results/closed-smaller-power.md) and is
[not normal](normal.md).
