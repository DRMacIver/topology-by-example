---
name: A common level for countably many sets of nodes
status: lean
lean: TopologyByExample.SouslinDowker.Tree.decide
---
## Statement

Call a set $Q$ of nodes *full above* $s$ if every extension of $s$ has
an extension in $Q$. Here extensions can include the node itself.
Given countably many sets $Q_i$ of nodes, there is a level $a$ such that
at each node of height at least $a$, each $Q_i$ either is full above the
node or contains no extension of it.

## Proof

For each $i$ take the set $D_i$ of nodes having no extension in $Q_i$.
Its minimal members form a countable antichain. Choose $a<\omega_1$
above the heights of all these minimal nodes, for every $i$. If $s$ has
height at least $a$ and some extension in $D_i$, a minimal member of $D_i$
below this extension must be a predecessor of $s$. Hence $s$ itself
belongs to $D_i$. Otherwise every extension of $s$ has an extension
in $Q_i$. $\blacksquare$
