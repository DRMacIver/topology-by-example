---
name: Sorgenfrey plane
aliases: [Sorgenfrey's half-open square topology]
cross_ids:
  steen-seebach: [84]
  pi-base: S000076
construction:
  operator: product
  args: [sorgenfrey-line, sorgenfrey-line]
lean:
  type: TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.SorgenfreyPlane
---
## Definition

The product $\mathbb{S} \times \mathbb{S}$ of two copies of the
[Sorgenfrey line](../sorgenfrey-line/index.md). A base is formed by the
half-open squares $[a, b) \times [c, d)$.

## Description

The standard example showing that a product of two Lindelöf spaces need not be
Lindelöf (and that a product of two normal spaces need not be normal). First
countability, separability and the Hausdorff property come from the line by
the product theorems; the only value asserted here is that the plane is not
Lindelöf, from which "not second countable" and "not metrizable" are derived.
The book's Example 84 is this space.

In Lean the plane is the product type
`TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine`, with no
new type of its own. `TopologyByExample.Spaces.SorgenfreyPlane`, adapted from
Mathlib's `Counterexamples/SorgenfreyLine.lean`, proves that each antidiagonal
is closed and discrete of cardinality $\mathfrak{c}$, and hence that the plane
is neither Lindelöf nor normal.
