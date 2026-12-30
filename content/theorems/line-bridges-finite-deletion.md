---
name: 'Strong connectedness after finitely many deletions in a space with bridges'
kind: general
concerns:
  properties: [strongly-connected, has-cut-point]
status: lean
lean: TopologyByExample.LineBridges.Rows.finite_deletion
---
## Statement

In a [space with rows of bridges](line-bridges-constant.md)
and at least one dense row, deleting any finite set leaves a
[strongly connected](../properties/strongly-connected.md) subspace.

## Proof

The old Hausdorff space $Y$ has no isolated points. Any such
point would belong to the dense row of marks, each of which
has an open real chart. Thus every tail of the row is dense
in $Y$, since a finite subset is closed with empty interior.
All sufficiently late marks and bridges in this row survive
the deletion. Apply the
[retained row theorem](line-bridges-retaining-row.md).
$\blacksquare$
