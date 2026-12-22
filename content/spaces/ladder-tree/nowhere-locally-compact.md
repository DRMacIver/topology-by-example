---
value: true
status: lean
lean: instance
---
Every nonempty open set contains a set $[t]$, by the [definition of the topology](index.md). We show that no compact set
$K$ contains a set $[t]$.

Let $c$ be the infinite sequence extending $t$ by zeros. It is not strictly increasing, so it is missing. The compact
set $K$ is therefore [disjoint from $[c|n]$ for some $n$](index.md), and we may take $n$ at least the length of $t$.
But the node $c|n$ belongs to $[t]\cap[c|n]$, so $[t]\not\subseteq K$. $\blacksquare$
