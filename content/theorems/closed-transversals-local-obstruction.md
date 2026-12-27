---
name: 'Closed transversals in every neighbourhood'
kind: general
concerns:
  properties: [locally-lindelof, locally-ccc]
status: lean
lean: TopologyByExample.not_local_of_closed_transversals
---
## Statement

Let $p\in X$ and let $(V_i)_{i\in I}$ be an uncountable family of
pairwise disjoint open sets. Suppose that in each open neighbourhood
$U$ of $p$ we can choose $x_i\in U\cap V_i$ for every $i$ so that
$\{x_i:i\in I\}$ is closed in $X$. Then $X$ is neither
[locally Lindelöf](../properties/locally-lindelof.md) nor
[locally ccc](../properties/locally-ccc.md).

## Proof

Given a neighbourhood $S$ of $p$, choose such an open $U$ inside $S$.
The traces of the $V_i$ on $S$ are pairwise disjoint nonempty open
sets, so $S$ fails the countable chain condition. The chosen points
form a closed discrete subspace of $S$, since $V_i$ isolates $x_i$
among them. It is uncountable and hence cannot be a closed subspace
of a Lindelöf space. $\blacksquare$
