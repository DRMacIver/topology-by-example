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

The **doubled discrete real line** is $\mathbb R\times\{0,1\}$, with the real
factor discrete and the two-point factor indiscrete. Its open sets are unions
of the pairs $\{x\}\times\{0,1\}$.

## Description

This space is [not locally arc connected](locally-arc-connected.md). Its
pairs are open connected neighbourhoods, but neither point in a pair is
isolated. It is [limit point compact](../../theorems/product-indiscrete-limit-point-compact.md)
and [not Lindelöf](../../theorems/product-lindelof-first-factor.md).
