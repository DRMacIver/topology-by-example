---
name: Lexicographically ordered unit square
aliases: [lexicographic unit square, lexicographic ordering on the unit square]
cross_ids:
  steen-seebach: [48]
  pi-base: S000041
construction: base
lean:
  type: TopologyByExample.LexicographicSquare
  module: TopologyByExample.Spaces.LexicographicSquare
---
## Definition

The set $I^2 = [0, 1] \times [0, 1]$ with the lexicographic order,
$(a, b) < (c, d)$ iff $a < c$, or $a = c$ and $b < d$, and the order topology:
the topology whose subbase is the family of open rays
$\{p : p < q\}$ and $\{p : p > q\}$, $q \in I^2$. Its open intervals
$(p, q) = \{r : p < r < q\}$ and its open rays form a base.

## Description

A compact, first countable Hausdorff space that is not separable: each vertical
segment $\{x\} \times (0, 1)$ is open. It is the S1 base space for the row
"first countable, Lindelöf, Hausdorff, but not separable". The book's
Example 48 is this space.

In Lean it is `TopologyByExample.LexicographicSquare`, Mathlib's lexicographic
product `unitInterval ×ₗ unitInterval` with the order topology
(`Preorder.topology`); Mathlib does not construct this example itself.
