---
name: Second countability of the cofinite refinement implies second countability of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectSecondCountableTopology
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [second
countable](../properties/second-countable.md), then $X$ is second countable.

## Proof

Choose a countable basis of sets $U_n\setminus F_n$ in the refinement. This is
possible because every basis in a second countable space contains a countable basis.
Take the original interiors of $U_n\setminus G$ for $G\subseteq F_n$. There are
countably many such interiors.

If $x\in W$ and $W$ is open in $X$, choose $n$ with $x\in U_n\setminus F_n\subseteq
W$. Taking $G=F_n\setminus W$ gives $U_n\setminus G=U_n\cap W$, already an open
neighbourhood of $x$ inside $W$. $\blacksquare$
