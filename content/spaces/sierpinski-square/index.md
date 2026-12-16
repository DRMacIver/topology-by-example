---
name: Square of the Sierpiński space
aliases: [diamond poset, diamond poset with its Alexandrov topology, four-element Boolean algebra with its Alexandrov topology]
cross_ids:
  pi-base: S000144
construction:
  operator: product
  args: [sierpinski-space, sierpinski-space]
lean:
  type: Prop × Prop
  module: TopologyByExample.Spaces.General.Bundle15
forms:
  subject: the square of the Sierpiński space
---
## Definition

The space is the product $S \times S$ of [Sierpiński space](../sierpinski-space/index.md)
$S = \{0, 1\}$, whose open sets are $\emptyset$, $\{1\}$ and $S$, with itself. It has four
points, $(0, 0)$, $(0, 1)$, $(1, 0)$ and $(1, 1)$, and its open sets are $\emptyset$,
$\{(1, 1)\}$, $\{(1, 1), (0, 1)\}$, $\{(1, 1), (1, 0)\}$, $\{(1, 1), (0, 1), (1, 0)\}$ and the
whole space.

Order $S$ by $0 \le 1$ and $S \times S$ coordinatewise. The order is the *diamond*: $(0, 0)$ at
the bottom, $(1, 1)$ at the top and the two incomparable points $(0, 1)$ and $(1, 0)$ between.
The open sets listed are exactly its upper sets:
[the space is the diamond with its Alexandrov topology](results/diamond-poset.md).

## Description

The top point $(1, 1)$ lies in every nonempty open set, so any two nonempty open sets meet: the
space is [hyperconnected](../../theorems/product-hyperconnected.md), and it is
[path connected](../../theorems/product-path-connected.md). Dually, the bottom point $(0, 0)$ lies
in every nonempty closed set, so the space is [ultraconnected](../../theorems/product-ultraconnected.md)
and hence normal, since any two nonempty closed sets meet. It is
[T₀](../../theorems/product-t0.md) but [not T₁](../../theorems/product-t1.md).

Normality does not pass to the subspace without the bottom point: there the two middle points are
closed and cannot be separated by open sets, so the space is
[not completely normal](completely-normal.md). The square of a completely normal space need not
be completely normal.
