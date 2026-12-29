---
name: Covering a subspace of countable spread by compact sets
kind: general
concerns:
  properties: [core-compact, submetacompact, countable-spread, sigma-compact]
status: lean
lean: TopologyByExample.CoreCompactSpace.exists_isSigmaCompact_of_countableSpread
---
## Statement

Let $X$ be [core-compact](../properties/core-compact.md) and
[submetacompact](../properties/submetacompact.md). Every subspace
$A$ of [countable spread](../properties/countable-spread.md) is
contained in a [σ-compact](../properties/sigma-compact.md) subset
of $X$.

## Proof

Cover $X$ by open sets way below $X$. By submetacompactness there is
a sequence of refining open covers such that every point belongs to
only finitely many members of at least one of them. All members of
all these covers are still way below $X$.

Fix one such cover $\mathcal U$. For each finite $P\subseteq\mathcal U$
put
$$
K(P)=X\setminus\bigcup(\mathcal U\setminus P).
$$
This closed set is compact. It lies in $\bigcup P$, a finite union
of sets way below $X$. Adjoin the complement of $K(P)$ to any open
cover of $K(P)$ and take finitely many members covering $\bigcup P$.
After discarding the complement these still cover $K(P)$.

For $x\in A$ put $P_x=\{U\in\mathcal U:x\in U\}$. Fix a positive
integer $k$ and choose one representative $x$ for each distinct $P_x$
of size $k$. The representatives form a discrete subspace. Indeed,
if $y$ is another representative in the open set $\bigcap P_x$, then
$P_x\subseteq P_y$ and their sizes agree, forcing $x=y$.
Thus only countably many such $P_x$ occur. Since $x\in K(P_x)$,
we obtain the desired cover by taking these compact sets over all
$k$ and all covers in the sequence. $\blacksquare$
