---
value: true
status: lean
lean: TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
---
## Proof

Each point $x$ lies in some open star $S_n = \{g_n\} \cup I_{n-1} \cup I_n$. Any point outside $S_{n-1} \cup S_n \cup S_{n+1}$ has an open star (or intersection of two adjacent stars) disjoint from $S_n$, so $\overline{S_n} \subseteq S_{n-1} \cup S_n \cup S_{n+1}$. Because every subset of a single star $S_k$ is compact, $\overline{S_n}$ is a union of three compact sets and is therefore compact. $\blacksquare$
