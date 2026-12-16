---
name: Closed subspaces of k-Lindelöf spaces are k-Lindelöf
kind: general
concerns:
  properties: [k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.kLindelof_closed
---
## Statement

Every closed subspace of a [$k$-Lindelöf](../properties/k-lindelof.md)
space is $k$-Lindelöf.

## Proof

Let $A$ be closed in $X$. Given a $k$-cover of $A$, replace each
member $U$ by $U\cup(X\setminus A)$. This set is proper, and open
since its complement $A\setminus U$ is closed in $X$.

Every compact $K\subseteq X$ meets $A$ in a compact set contained
in some $U$, so the enlarged sets form a $k$-cover of $X$.
If $X$ is $k$-Lindelöf, take a countable $k$-subcover. Restricting
it to $A$ gives a $k$-subcover of the original family, since compact
sets in $A$ are compact in $X$. $\blacksquare$
