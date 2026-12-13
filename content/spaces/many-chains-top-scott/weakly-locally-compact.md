---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.manyChainsTop_not_weaklyLocallyCompactSpace
---
## Proof

Every open neighbourhood of the top point meets every chain $m \in \mathbb{N}$ at some point $(m, k_m)$. If $K$ is any neighbourhood of the top point, then the open sets $U_n = \{\top\} \cup \{(m, j) : m < n \text{ or } j > k_m\}$ for $n \in \mathbb{N}$ form an open cover of $K$ with no finite subcover, since $(N, k_N) \in K \setminus U_N$. Hence the top point has no compact neighbourhood, and the space is not weakly locally compact. $\blacksquare$
