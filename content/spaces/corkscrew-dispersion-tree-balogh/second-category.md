---
value: false
status: lean
lean: TopologyByExample.Balogh.CorkscrewTree.isMeagre
lean_proof: "fun h ↦ h TopologyByExample.Balogh.CorkscrewTree.isMeagre"
---
For $n\in\mathbb Z$ let $X_n=\bigcup_{w\in N}c_w(q_n(P))$, where $q_n:P\to T$ is the inclusion of the $n$-th copy of $P$. The space $X$ is the union of $\{a\}$, $\iota(D)$ and the sets $X_n$. We show that these sets are closed and have empty interior.

The set $\{a\}$ is closed, since $X$ is [T₁](t1.md). It is not open, since $X$ is [connected](../../theorems/strongly-connected-implies-connected.md) and has more than one point. The set $\iota(D)$ is [closed](countably-metacompact.md). The set $X_n$ does not meet $\iota(D)$ and does not contain $a$. For each node $w$ the set $c_w^{-1}(X_n)$ is $q_n(P)$ or $q_n(P)\cup\{a^-\}$. The set $q_n(P)$ is [closed in $T$](../tychonoff-corkscrew/results/closed-plank.md), and so $X_n$ is closed.

Let $w$ be a node, and let $U$ be an open neighbourhood of $w$. Since $c_w(a^-)=w$, the set $c_w^{-1}(U)$ is a neighbourhood of $a^-$. Hence it contains $q_m(P)$ for all sufficiently small $m$. So $U$ contains points outside $\iota(D)$. The sets $q_m(P)$ and $q_n(P)$ are disjoint for $m\le n-2$, since only consecutive planks are glued. So $U$ also contains points outside $X_n$. Thus neither $\iota(D)$ nor $X_n$ contains a nonempty open set, and $X$ is meagre. $\blacksquare$
