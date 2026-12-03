---
name: Normality from countable clopen envelopes
kind: general
status: lean
lean: TopologyByExample.normalSpace_of_countable_clopen_envelopes
references:
- {source: nyikos-1999-dowker, locator: "pp. 265–266"}
---
## Statement

Let $X$ be a [locally compact](../properties/locally-compact.md), [zero-dimensional](../properties/zero-dimensional.md) Hausdorff space. Suppose every countable closed subset of $X$ is contained in a countable clopen set, and that for every pair of disjoint closed subsets of $X$ at least one of them is countable. Then $X$ is [normal](../properties/normal.md).

## Proof

Let $A$ and $B$ be disjoint closed subsets of $X$. By hypothesis at least one of $A$ and $B$ is countable; exchanging their roles if necessary, we may assume $A$ is countable. Choose a countable clopen set $Z \subseteq X$ containing $A$.

As a clopen subspace of a locally compact Hausdorff space, $Z$ is locally compact Hausdorff and hence [regular](t2-weakly-locally-compact-implies-regular.md). Being countable, $Z$ is a countable union of compact singletons, so it is $\sigma$-compact and therefore [Lindelöf](sigma-compact-implies-lindelof.md). Since every [regular Lindelöf space is normal](regular-lindelof-implies-normal.md), the subspace $Z$ is normal.

Separate the disjoint closed subsets $A$ and $B \cap Z$ of $Z$ by disjoint open subsets $U$ and $V$ of $Z$. Because $Z$ and $X \setminus Z$ are both open in $X$, the sets $U$ and $V \cup (X \setminus Z)$ are disjoint open subsets of $X$ containing $A$ and $B$ respectively. Hence $X$ is normal. $\blacksquare$
