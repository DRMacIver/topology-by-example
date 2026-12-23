---
name: Double arrow square
construction:
  operator: product
  args: [double-arrow, double-arrow]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace)"}
lean:
  type: "TopologyByExample.DoubleArrow × TopologyByExample.DoubleArrow"
  module: TopologyByExample.Theorems.Consolidated.Sweep30Part02
forms:
  subject: the double arrow square
---
## Definition

The [product](../../operators/product.md) of two copies of the
[double arrow space](../double-arrow/index.md).

## Description

The square is compact Hausdorff, hence normal, but
[fails complete normality](completely-normal.md). The obstruction comes
from a discrete antidiagonal of cardinality continuum on the upper arrows.
