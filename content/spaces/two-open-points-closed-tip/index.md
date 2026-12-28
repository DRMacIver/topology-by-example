---
name: Two isolated points above the right order space with a closed tip
construction:
  operator: two-open-points
  args: [closed-tip-right-order-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoOpenPoints TopologyByExample.OrdinalTip.Space
  module: TopologyByExample.Spaces.OrdinalTipLoops
forms:
  subject: the extension of the right order space with a closed tip by two isolated points
---
## Definition

Let $X$ be the [right order space with a closed tip](../closed-tip-right-order-omega-one/index.md),
with tip $p$ and ordinal part $\omega_1$. Form its
[extension by two isolated points](../../operators/two-open-points.md),
adjoining $b_0,b_1$. Every open set meeting $X$ contains both $b_0,b_1$
and has open trace on $X$. Every subset of the added pair is open.

## Description

The added points are isolated and
[dense](../../theorems/two-open-points-dense-isolated-points.md). Every
neighbourhood of $p$ contains a loop that is not contractible in the whole
space, so the space is
[not semilocally simply connected](semilocally-simply-connected.md).
