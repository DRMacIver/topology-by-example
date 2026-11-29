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

A compact, first countable Hausdorff space that is not separable: the vertical
segments $\{x\} \times (0, 1)$, $x \in I$, are uncountably many pairwise
disjoint nonempty open sets.
