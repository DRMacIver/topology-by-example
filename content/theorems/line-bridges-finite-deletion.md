---
name: A space with a dense row of bridges stays strongly connected after finite deletions
kind: general
concerns:
  properties: [strongly-connected, has-cut-point]
status: lean
lean: TopologyByExample.LineBridges.Rows.finite_deletion
---
## Statement

In the [construction by rows of bridges](line-bridges-constant.md)
suppose one row of marks $\{p_{in}:n\in\mathbb N\}$ is dense in $Y$.
Deleting any finite set from the enlarged space leaves a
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
