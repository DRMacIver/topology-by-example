---
name: One-point compactification preserves being a Baire space
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.baire, result.baire]
status: lean
lean: TopologyByExample.onePoint_baireSpace
---
## Statement

If $X$ is a [Baire space](../properties/baire.md), then so is its one-point compactification $X^+$.

## Proof

Let $(U_n)_{n \in \mathbb{N}}$ be dense open subsets of $X^+$ and let $V \subseteq X^+$ be a nonempty open set. If $V$ meets the open subspace $X$, then the traces $U_n \cap X$ are dense open in $X$, so $\bigcap_n (U_n \cap X)$ meets $V \cap X$ by the Baire property of $X$. Otherwise $V = \{\infty\}$ is an isolated singleton, so every dense set $U_n$ contains $\infty \in V \cap \bigcap_n U_n$. $\blacksquare$
