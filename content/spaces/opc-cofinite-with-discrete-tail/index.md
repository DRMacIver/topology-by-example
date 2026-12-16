---
name: One-point compactification of the cofinite space with a discrete tail
construction:
  operator: one-point-compactification
  args: [cofinite-with-discrete-tail]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.CofiniteWithDiscreteTail
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
forms:
  subject: the one-point compactification of the cofinite space with a discrete tail
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[cofinite space with a discrete tail](../cofinite-with-discrete-tail/index.md).

## Description

Every one-point compactification is compact and therefore countably metacompact, whereas the
cofinite space with a discrete tail is not countably metacompact.
