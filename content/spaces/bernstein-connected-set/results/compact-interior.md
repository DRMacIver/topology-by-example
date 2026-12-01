---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.BernsteinPlane.interior_compact_eq_empty
---
## Statement

Every compact subset of $A$ has empty interior relative to $A$.

## Proof

Let $K\subseteq A$ be compact. Its image in the plane is compact and hence
closed. If an open plane set $U$ satisfied $\emptyset\ne U\cap A\subseteq K$,
density of $A$ would give $U\subseteq\overline{U\cap A}\subseteq K$.
But the complement of $A$ is dense too, contradicting $U\subseteq K\subseteq A$. $\blacksquare$
