---
name: Indiscrete space with at least two points
aliases: [two-point indiscrete space, indiscrete topology on two points, trivial topology on two points]
family: indiscrete-spaces
hypothesis: [nontrivial]
hypothesis_phrase: "$X$ has at least two points"
order: 1
example: "the two-point set $\\{0, 1\\}$"
example_name: "the two-point indiscrete space"
witness: {X: WithTopology Bool ⊤}
cross_ids:
  steen-seebach: [4]
  pi-base: [S000004, S000190, S000193, S000194]
construction: base
lean:
  module: TopologyByExample.Spaces.IndiscretePair
references:
  - {source: steen-seebach-2e, locator: "Example 4", note: "the indiscrete topology on any set with at least two points, a family that includes this space"}
forms:
  subject: the indiscrete space with at least two points
---
## Definition

A set $X$ with at least two points, finite or infinite, whose only open sets are
$\emptyset$ and $X$. The smallest is the two-point set $\{0, 1\}$ with the open sets
$\emptyset$ and $\{0, 1\}$.

## Description

The space is [indiscrete](../../families/indiscrete-spaces/values/indiscrete.md) and
[has at least two points](../../families/indiscrete-spaces/values/nontrivial.md), so it is
not T₀, since
[indiscrete T₀ spaces have at most one point](../../theorems/indiscrete-t0-implies-subsingleton.md).
Since [T₁ spaces are T₀](../../theorems/t1-implies-t0.md), it is not T₁, and so it is neither
[Hausdorff](../../theorems/t2-implies-t1.md) nor
[Urysohn](../../theorems/urysohn-implies-t2.md), nor metrizable, since
[metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md).

It is [zero-dimensional](../../theorems/indiscrete-implies-zero-dimensional.md) but not
totally disconnected, since
[totally disconnected spaces are T₁](../../theorems/totally-disconnected-implies-t1.md).
So zero-dimensionality does not imply total disconnectedness without T₀.
