---
name: Simultaneous accumulation along branches
status: lean
lean: TopologyByExample.SouslinDowker.Tree.simultaneous
---
## Statement

Given countably many sets $Q_i$ of nodes and a level $a$, there is a
limit level $b>a$ with the following property. Whenever $Q_i$ is [full
above](deciding-level.md) a node $s$ at level $a$, each extension of $s$ at level $b$ has
predecessors in $Q_i$ of heights cofinal in $b$.

## Proof

Begin with $a_0=a$. For each $i$, the set $M_{i,j}$ of minimal elements
of $\{x\in Q_i:\operatorname{ht}(x)>a_j\}$ is a countable antichain. Take $a_{j+1}$ above
$a_j$ and all their heights for all $i$, and put $b=\sup_j a_j$. If $Q_i$
is full above $s$, the predecessor at height $a_{j+1}$ of any node at
level $b$ extending $s$ has an extension in $Q_i$. The first node of $Q_i$
on this extended branch above $a_j$ belongs to $M_{i,j}$ and occurs below $a_{j+1}$. It is
therefore on the original branch to level $b$. $\blacksquare$
