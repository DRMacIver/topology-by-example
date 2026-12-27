---
name: 'A local criterion for the Baire property'
kind: general
concerns:
  properties: [baire, second-category]
status: lean
lean: TopologyByExample.baire_of_open_secondCategory
---
## Statement

If every nonempty open subspace of $X$ is of
[second category](../properties/second-category.md), then $X$ is
[Baire](../properties/baire.md).

## Proof

If $X$ fails the Baire property, some nonempty open set $U$ is
contained in a countable union of closed nowhere dense sets $F_n$.
Each $U\cap F_n$ is closed in $U$ and has empty interior there since
$U$ is open in $X$. Thus $U$ is meagre in itself. $\blacksquare$
