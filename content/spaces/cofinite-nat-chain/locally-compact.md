---
value: true
status: lean
lean: TopologyByExample.MainClosures.cofiniteChain_locallyCompactSpace
---
## Proof

For each $n \in \mathbb{Z}$, every subset of the open star $S_n = \{g_n\} \cup I_{n-1} \cup I_n$ is compact: any open cover contains a member meeting $g_n$ (if $g_n$ lies in the subset), which misses only finitely many points of $I_{n-1} \cup I_n$, or else any single member covering a link point misses only finitely many points of that link. Hence every neighbourhood $U$ of a point $x \in S_n$ contains the compact neighbourhood $U \cap S_n$ of $x$. $\blacksquare$
