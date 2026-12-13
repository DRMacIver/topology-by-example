---
value: true
status: lean
lean: TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
---
The space is $T_1$ and normal because every subset not containing $\infty$ is open. Let $F$ be closed. If $\infty \notin F$, then $F$ is already open and hence $G_\delta$. If $\infty \in F$, then $F = \bigcap_{k \in \mathbb{N}} (F \cup \{(f, n) : n \ge k\})$, where each term is open because it contains $\infty$ and misses at most $k$ points on each spine. $\blacksquare$
