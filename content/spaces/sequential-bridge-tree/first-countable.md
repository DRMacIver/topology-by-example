---
value: false
status: lean
lean: TopologyByExample.SequentialBridgeTree.not_firstCountableTopology
---
Suppose the apex $a$ has a decreasing countable neighbourhood base $U_0\supseteq U_1\supseteq\cdots$.
Choose distinct apexes $b_0,b_1,\dots$. By the
[result on neighbourhoods of apexes](results/apex-neighbourhoods.md) each $U_n$ contains a
child $y_n$ of $b_n$. The set $S=\{y_n:n\in\mathbb N\}$ contains at most one child of each vertex, so it
is [closed](results/one-child-sets.md), and it does not contain $a$. Hence $X\setminus S$ is a
neighbourhood of $a$, so it contains some $U_n$. But $y_n\in U_n\cap S$, a contradiction.
$\blacksquare$
