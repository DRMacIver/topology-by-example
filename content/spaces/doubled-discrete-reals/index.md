---
name: Doubled discrete real line
cross_ids:
  steen-seebach: [5]
construction:
  operator: product
  args: [discrete-reals, indiscrete-pair]
lean:
  type: TopologyByExample.DoubledDiscreteReals.Space
  module: TopologyByExample.Spaces.DoubledDiscreteReals
references:
  - {source: steen-seebach-2e, locator: 'Example 5, item 7, p. 44'}
forms:
  subject: the doubled discrete real line
---
## Definition

The **doubled discrete real line** is the product $\mathbb{R} \times \{0, 1\}$ of the
[real line with the discrete topology](../discrete-reals/index.md) and the
[two-point indiscrete space](../indiscrete-pair/index.md). Its open sets are arbitrary unions
of the two-point *blocks* $\{x\} \times \{0, 1\}$ ($x \in \mathbb{R}$).

## Description

Each block $\{x\} \times \{0, 1\}$ is the smallest open neighbourhood of both of its points,
so every nonempty open set has at least two points and no point is isolated; yet every
injectively path connected subset has at most one point, so the space is
[not locally injectively path connected](locally-injectively-path-connected.md). It is
[limit point compact](../../theorems/product-indiscrete-limit-point-compact.md) and
[not Lindelöf](../../theorems/product-lindelof-first-factor.md).
