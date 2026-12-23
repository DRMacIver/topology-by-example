---
name: 'Connected subsets and countable sets'
status: lean
lean: TopologyByExample.BucketHandle.connected_facts_space
order: 3
---
## Statement

1. Every connected subset of the bucket-handle continuum $B$ is nowhere dense or dense in $B$.
2. The set $B\setminus D$ is connected for every countable $D\subseteq B$.
3. For every countable $D\subseteq B$ there are different points $q_0,q_1,\dots$ of $B\setminus D$ such that $\{q_k:k\ge n\}$ is dense in $B$ for every $n$.

## Proof

*Part 1.* Let $A\subseteq B$ be connected. We can assume that $A$ is not empty. Then $\overline A$ is compact and connected. If $\overline A\ne B$, then $\overline A$ is nowhere dense, because [$B$ is indecomposable](indecomposable.md) and [proper subcontinua of indecomposable continua are nowhere dense](../../../theorems/indecomposable-subcontinua-nowhere-dense.md).

*Part 2.* The [composants](../../../theorems/composants-dense.md) of $B$ are dense, and they are [pairwise disjoint](../../../theorems/indecomposable-composants-disjoint.md). They are also meagre, since each composant is a [countable union of proper subcontinua](../../../theorems/composants-countable-compact-union.md), and these are nowhere dense. So $B$, which is compact and Hausdorff and hence not a countable union of meagre sets, has uncountably many composants, and one of them is disjoint from $D$. This composant $C$ is a union of connected sets with a common point, so it is connected. As $C\subseteq B\setminus D\subseteq\overline C$, the set $B\setminus D$ is connected.

*Part 3.* Every nonempty open subset $U$ of $B$ is uncountable. For this we can assume that $U\ne B$, because the Hausdorff space $B$ has more than one point and so it has a nonempty open subset different from $B$. Let $x\in U$, and let $f\colon B\to[0,1]$ be continuous with $f(x)=1$ and $f(y)=0$ for all $y\notin U$. Since $B$ is connected, $f$ takes every value in $[0,1]$, and it takes the positive values in $U$. Let $U_0,U_1,\dots$ be a base of nonempty open sets, listed in such a way that every member of the base occurs infinitely often. Choose $q_k\in U_k\setminus D$ different from $q_0,\dots,q_{k-1}$ for $k=0,1,\dots$. For every $n$ the set $\{q_k:k\ge n\}$ meets every member of the base. $\blacksquare$
