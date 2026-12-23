---
name: 'The continuum without a point'
status: lean
lean: TopologyByExample.BucketHandle.connected_facts_punctured
order: 4
---
## Statement

Let $o\in B$ be the point all of whose coordinates are $0$, and let $P=B\setminus\{o\}$.

1. Every connected subset of $P$ is nowhere dense or dense in $P$.
2. The set $P\setminus D$ is connected for every countable $D\subseteq P$.
3. For every countable $D\subseteq P$ there are different points $q_0,q_1,\dots$ of $P\setminus D$ such that $\{q_k:k\ge n\}$ is dense in $P$ for every $n$.
4. The space $P$ is not [pseudocompact](../../../properties/pseudocompact.md).

## Proof

We use the [corresponding facts for $B$](connected-subsets.md). The set $P$ is open in $B$. It is dense in $B$, because $B$ is connected and has more than one point, so $o$ is not isolated.

*Part 1.* Let $A\subseteq P$ be connected. If $A$ is dense in $B$, then it is dense in $P$. Otherwise $A$ is nowhere dense in $B$, and so it is nowhere dense in the open subspace $P$.

*Part 2.* We have $P\setminus D=B\setminus(D\cup\{o\})$.

*Part 3.* Apply the statement for $B$ to the countable set $D\cup\{o\}$. The points $q_k$ are in $P\setminus D$, and a dense subset of $B$ that is contained in $P$ is dense in $P$.

*Part 4.* Let $d$ be a metric for $B$. The function $x\mapsto1/d(x,o)$ is continuous on $P$, and it is not bounded because $o$ is in the closure of $P$. $\blacksquare$
