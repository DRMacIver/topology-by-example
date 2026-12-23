---
name: 'The Stone–Čech compactification of the continuum without a point'
status: lean
lean: TopologyByExample.BucketHandle.connected_facts_beta
order: 5
---
## Statement

Let $o\in B$ be the point all of whose coordinates are $0$, let $P=B\setminus\{o\}$, and let $\beta P$ be the Stone–Čech compactification of $P$.

1. The space $\beta P$ is connected.
2. Every connected subset of $\beta P$ is nowhere dense or dense in $\beta P$.
3. For every countable $D\subseteq \beta P$ there are different points $q_0,q_1,\dots$ of $\beta P\setminus D$ such that $\{q_k:k\ge n\}$ is dense in $\beta P$ for every $n$.
4. The space $\beta P$ has cardinality $2^{\mathfrak c}$.

## Proof

We use the [facts for $P$](punctured-connected-subsets.md). We regard $P$ as a dense subspace of $\beta P$. The space $P$ is connected, since no countable set separates it. As $P$ is dense in $\beta P$, this gives part 1.

Let $\pi\colon\beta P\to B$ be the continuous extension of the inclusion of $P$. (∗) *If $\pi(a)=x\in P$, then $a=x$.* Let $C\subseteq P$ be a compact neighbourhood of $x$ in $B$, and let $V$ be the interior of $C$ in $B$. The set $\pi^{-1}(V)$ is an open neighbourhood of $a$, so $a$ is in the closure of $P\cap\pi^{-1}(V)=V$ in $\beta P$. As $C$ is compact, this closure is contained in $C\subseteq P$. So $a\in P$ and $a=\pi(a)=x$. Hence $P=\pi^{-1}(P)$ is open in $\beta P$.

*Part 2.* Let $A\subseteq\beta P$ be connected and suppose that $A$ is not nowhere dense. So $\overline A$ contains a nonempty open set $G$ of $\beta P$. The set $G\cap P$ is nonempty and open in $P$, and so in $B$. It is contained in $\pi(\overline A)$, and so in the closure of $\pi(A)$. The set $\pi(A)$ is connected and not nowhere dense, so it is [dense in $B$](connected-subsets.md). Let $V$ be a nonempty open subset of $\beta P$. Then $V\cap P$ is nonempty and open in $B$, so it contains a point $\pi(a)$ with $a\in A$. By (∗) we have $a=\pi(a)\in V$. So $A$ is dense in $\beta P$.

*Part 3.* Apply the statement for $P$ to the set $D\cap P$, and use that $P$ is dense in $\beta P$.

*Part 4.* The space $\beta P$ is separable and Hausdorff, so [it has at most $2^{\mathfrak c}$ points](../../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md). Let $x_0,x_1,\dots$ be different points of $P$ that converge to $o$ in $B$. Every subset of $\{x_n:n\in\mathbb N\}$ is closed in $P$. Let $e\colon\beta\mathbb N\to\beta P$ be the continuous extension of the map $n\mapsto x_n$. We regard the points of $\beta\mathbb N$ as ultrafilters on $\mathbb N$. If $\mathcal U$ and $\mathcal V$ are different, then there is a set $S\in\mathcal U$ with $S\notin\mathcal V$. The sets $\{x_n:n\in S\}$ and $\{x_n:n\notin S\}$ are disjoint and closed in the metrizable space $P$. So there is a continuous function $f\colon P\to[0,1]$ with the value $0$ on the first set and $1$ on the second. The extension of $f$ to $\beta P$ has the value $0$ at $e(\mathcal U)$ and $1$ at $e(\mathcal V)$. So $e$ is injective. The space $\beta\mathbb N$ has [cardinality $2^{\mathfrak c}$](../../stone-cech-naturals/cardinality-2-to-c.md). $\blacksquare$
