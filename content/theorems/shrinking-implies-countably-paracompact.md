---
name: 'Shrinking spaces are countably paracompact'
kind: implication
hypotheses: [shrinking]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompact_of_shrinking
---
## Statement

Every [shrinking](../properties/shrinking.md) space is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $(U_n)$ be a countable open cover and put $G_n=\bigcup_{i\le n}U_i$.
Shrink the cover $(G_n)$ to an open cover $(W_n)$ with
$\overline{W_n}\subseteq G_n$. Put
$$
V_n=G_n\setminus\bigcup_{i<n}\overline{W_i}.
$$
These open sets cover, since each point $x$ belongs to $V_n$ for the least
$n$ with $x\in G_n$. They are locally finite, since $W_i$ misses
every $V_n$ with $n>i$. Splitting $V_n$ into the finitely many open sets
$V_n\cap U_i$ for $i\le n$ gives a locally finite refinement of the
original cover. $\blacksquare$
