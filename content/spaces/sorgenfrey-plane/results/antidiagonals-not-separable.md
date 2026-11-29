---
name: Antidiagonals are not separable
status: lean
lean: TopologyByExample.SorgenfreyLine.not_separableSpace_antidiagonal
order: 5
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

For every $c \in \mathbb{R}$, the antidiagonal
$L_c = \{(x, y) : x + y = c\}$, with the subspace topology of
$\mathbb{S} \times \mathbb{S}$, is not separable.

## Proof

The space $L_c$ is [discrete](antidiagonals-discrete.md), so each of its points
is an open set, and a dense subset must contain every point. So the only dense
subset of $L_c$ is $L_c$ itself, which is uncountable, since it
[has cardinality $\mathfrak{c}$](antidiagonals-cardinality.md). $\blacksquare$

The plane itself is separable, since the line is
[separable](../../sorgenfrey-line/separable.md) and
[a product of two separable spaces is separable](../../../theorems/product-separable.md),
and each $L_c$ is [closed](antidiagonals-closed.md). So a closed subspace of a
separable space need not be separable.
