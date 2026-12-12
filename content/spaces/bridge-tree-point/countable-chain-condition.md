---
value: false
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_ccc
---
## Proof

Let $V=(Z\setminus\{q\})\times\mathbb N$ be the set of parameters for new children
in each bridge. It has cardinality $\mathfrak c$ by the
[cardinality of the punctured fan](../punctured-knaster-kuratowski-fan/cardinality-c.md).
For $v\in V$, take $U_v$ to consist of the vertices at depth at least two whose
first step from an initial vertex has parameter $v$.

These sets are pairwise disjoint. Each is nonempty, since we may start at $a_0$
and take successive steps $v$ and $(p,0)$. Each misses the starting space.
In a bridge its preimage is empty, $V$, or $V\cup\{e\}$, according as the parent
has no first step or a different first step, has first step $v$ and depth one,
or already belongs to $U_v$. All three preimages are open, so the sets $U_v$ are open. $\blacksquare$
