---
value: false
status: lean
lean: TopologyByExample.SouslinDowker.Point.not_countablyMetacompact
lean_proof: 'by exact TopologyByExample.SouslinDowker.Point.not_countablyMetacompact _'
---
## Proof

For $n\in\mathbb N$ let $D_n$ consist of the points of rank at least $n$.
It is closed since a basic neighbourhood contains no point of higher rank
than its centre. The $D_n$ decrease to the empty set. For any open
$G_n\supseteq D_n$, the closed complement of $G_n$ is disjoint from
$D_n$, so [no cone rooted at a suitable level](results/separate.md) meets both.
Every such cone meets $D_n$ by normality of the tree, so the complement
of $G_n$ has bounded height. The countably many bounds have a common
strict upper bound in $\omega_1$. All points at that height belong to
every $G_n$, contrary to the
[decreasing closed set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$
