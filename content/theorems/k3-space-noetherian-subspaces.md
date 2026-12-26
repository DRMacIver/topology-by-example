---
name: 'Noetherian subspaces of $k_3$-spaces are finite'
kind: general
concerns:
  properties: [k3-space, noetherian, finite]
status: lean
lean: TopologyByExample.CompactTests.KThree.finite_of_noetherian_subspace
---
## Statement

Every [Noetherian](../properties/noetherian.md) subspace of a
[$k_3$-space](../properties/k3-space.md) is [finite](../properties/finite.md).

## Proof

Let $S$ be such a subspace of $X$ and $A\subseteq S$. For any compact
Hausdorff subspace $K$ of $X$, the set $A\cap K$ is compact since
every subset of $S$ is compact. It is therefore closed in $K$. The
$k_3$ property makes $A$ closed in $X$. Thus $S$ is both discrete
and compact, so it is finite. $\blacksquare$
