---
name: The space is normal
status: lean
lean: TopologyByExample.ArensFort.instNormalSpace
order: 3
references:
  - {source: steen-seebach-2e, locator: "Example 26", note: "as completely normal"}
---
## Statement

Any two disjoint closed subsets of $X$ have disjoint open neighbourhoods.

## Proof

Let $A$ and $B$ be disjoint closed sets. At most one of them contains $p$; by
exchanging the roles of $A$ and $B$ we may assume that $p \notin A$. Then $A$ is
open, since it does not contain $p$, and $X \setminus A$ is open, since $A$ is
closed. So $A$ and $X \setminus A$ are disjoint open sets containing $A$ and $B$
respectively. $\blacksquare$
