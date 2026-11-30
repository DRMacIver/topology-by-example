---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_normalSpace_prod
references:
  - {source: steen-seebach-2e, locator: "Example 84"}
---
We show that the plane has two disjoint closed sets without disjoint open
neighbourhoods.

Let $P = \{(x, -x) : x \in \mathbb{Q}\}$ and
$T = \{(x, -x) : x \in \mathbb{R} \setminus \mathbb{Q}\}$. They are disjoint, and
both are closed, since they are
[subsets of an antidiagonal](results/subsets-of-antidiagonals-closed.md). But
[they have no disjoint open neighbourhoods](results/rational-irrational-points-not-separated.md).
$\blacksquare$

The line is [completely normal](../sorgenfrey-line/completely-normal.md),
so a product of two normal spaces need not be normal.
