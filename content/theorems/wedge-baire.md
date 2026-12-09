---
name: Closed-point wedge sum preserves being a Baire space
kind: transfer
operator: wedge
clauses:
  - [~arg1.baire, ~arg2.baire, result.baire]
status: lean
lean: TopologyByExample.wedge_baireSpace
---
## Statement

If $X$ and $Y$ are [Baire spaces](../properties/baire.md), then so is their closed-point wedge sum $X \vee Y$.

## Proof

If either summand lacks a closed point, $X \vee Y$ is a one-point space and is trivially Baire. Otherwise, the complements $X \setminus \{x_0\}$ and $Y \setminus \{y_0\}$ of the glued closed points embed as disjoint open subspaces of $X \vee Y$, each of which is Baire as an open subspace of a Baire space. Any nonempty open set $V \subseteq X \vee Y$ either meets one of these two open Baire subspaces or equals the isolated singleton $\{\text{glue}\}$; in either case $V$ meets every countable intersection of dense open subsets of $X \vee Y$. $\blacksquare$
