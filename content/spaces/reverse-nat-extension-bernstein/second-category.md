---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_secondCategory
---
## Proof

Bernstein's connected set $B$ is meagre in itself, so $B = \bigcup_{k \in \mathbb{N}} F_k$ with each $F_k$ nowhere dense in $B$. Because $B$ is open in $Y$, each $F_k$ is nowhere dense in $Y$. For each $n \in \mathbb{N}$, the closure of $\{n\}$ in $Y$ is $\{m \in \mathbb{N} : m \ge n\}$, which is disjoint from $B$ and hence has empty interior (as every nonempty open set in $Y$ meets $B$). Thus $Y = \bigcup_{k \in \mathbb{N}} F_k \cup \bigcup_{n \in \mathbb{N}} \{n\}$ is a countable union of nowhere dense sets, so $Y$ is meagre. $\blacksquare$
