---
name: Totally disconnected subspaces in spaces with no infinite discrete subspace
kind: general
concerns:
  properties: [no-infinite-discrete-subspace, totally-disconnected, finite]
status: lean
lean: TopologyByExample.IsTotallyDisconnected.finite_of_noInfiniteDiscreteSubspace
---
## Statement

If $X$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
every [totally disconnected](../properties/totally-disconnected.md) subspace
of $X$ is [finite](../properties/finite.md). In particular, if
$D\subseteq X$ has totally disconnected complement, then $X\setminus D$
is finite.

## Proof

Let $S$ be a totally disconnected subspace of $X$. A discrete subspace of
$S$ is also discrete as a subspace of $X$, so it is finite. Since $S$ is
[T₁](totally-disconnected-implies-t1.md), it follows that $S$ is
[Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md).

If $S$ were infinite, the descending chain condition would give a minimal
infinite closed subset $F$ of $S$. Every proper closed subset of $F$ would
then be finite. Thus $F$ could not be the union of two proper closed
subsets. In particular $F$ would be connected, contradicting total
disconnectedness. $\blacksquare$
