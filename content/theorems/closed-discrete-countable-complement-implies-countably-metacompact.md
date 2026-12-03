---
name: A closed discrete remainder with countable complement gives countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
concerns:
  properties: [countably-metacompact, t1]
---
## Statement

Every [T₁](../properties/t1.md) space having a closed discrete subset with countable complement is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $D \subseteq X$ be a closed discrete subset with $X \setminus D$ countable. For any subset $A \subseteq X$, the intersection $A \cap D$ is closed in the discrete subspace $D$ and hence closed in $X$ (since $D$ is closed). The remainder $A \setminus D$ is countable and is therefore a countable union of closed singletons (as $X$ is T₁). Thus every subset of $X$ is an $F_\sigma$ set. Taking complements, every subset—and in particular every closed subset—of $X$ is a $G_\delta$ set. By the [closed $G_\delta$ criterion](closed-gdelta-implies-countably-metacompact.md), $X$ is countably metacompact. $\blacksquare$
