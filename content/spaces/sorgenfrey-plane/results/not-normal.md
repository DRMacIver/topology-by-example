---
name: The plane is not normal
status: lean
lean: TopologyByExample.SorgenfreyLine.not_normalSpace_prod
order: 7
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
## Statement

The Sorgenfrey plane is not normal: it has two disjoint closed sets that do not
have disjoint open neighbourhoods.

## Proof

Let $P = \{(x, -x) : x \in \mathbb{Q}\}$ and
$T = \{(x, -x) : x \in \mathbb{R} \setminus \mathbb{Q}\}$. They are disjoint, and
both are closed, since they are
[subsets of an antidiagonal](subsets-of-antidiagonals-closed.md). But
[they have no disjoint open neighbourhoods](rational-irrational-points-not-separated.md).
$\blacksquare$

The line is [completely normal](../../sorgenfrey-line/results/completely-normal.md),
so a product of two normal spaces need not be normal.
