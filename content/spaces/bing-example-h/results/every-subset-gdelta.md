---
name: Every subset is a Gδ set
status: lean
lean: TopologyByExample.BingExampleH.isGδ_set
---
## Statement

Every subset of $X$ is a $G_\delta$ set.

## Proof

The set $M$ of distinguished points and the sets $L_n = \{x \in X \setminus M : x(\emptyset) \le n\}$ ($n \in \mathbb{N}$) form a [countable cover of $X$ by closed discrete subspaces](closed-discrete-cover.md). Every subset of a closed discrete subspace is closed in $X$: if $D$ is closed and discrete and $S \subseteq D$, then $D \setminus S$ is open in $D$ and hence $X \setminus S = (X \setminus D) \cup U$ for some open set $U$ with $U \cap D = D \setminus S$, so $S$ is closed.

Consequently, for any subset $A \subseteq X$, the intersections $A \cap M$ and $A \cap L_n$ are closed in $X$, so $A$ is a countable union of closed sets. Applying this to $X \setminus A$ shows that every subset of $X$ is a $G_\delta$ set. $\blacksquare$
