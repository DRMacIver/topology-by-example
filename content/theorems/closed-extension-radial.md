---
name: A closed extension preserves radiality
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.radial, result.radial]
status: lean
lean: TopologyByExample.closedExtension_radialSpace
---
## Statement

If $X$ is [radial](../properties/radial.md), then so is its closed extension $X^*$.

## Proof

Let $A \subseteq X^*$ and $z \in \overline{A}$. If the added dense isolated point $p$ lies in $A$, then the singleton $\{p\} \subseteq A$ converges to $z$ because every nonempty open set contains $p$. Otherwise $p \notin A$, so $z$ lies in the closed subspace $X$ and a well-ordered subset of $A \cap X$ converging to $z$ in $X$ also converges to $z$ in $X^*$. $\blacksquare$
