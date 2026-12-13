---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionBernstein.not_locallyRelativelyCompactSpace
---
## Proof

Every open neighbourhood $U$ of $0 \in \mathbb{N}$ in $Y = B \sqcup \mathbb{N}$ contains $B \cup \{0\}$. Every point $n \in \mathbb{N}$ lies in $\overline{U}$ because every open neighbourhood of $n$ contains $B \cup \{0, \dots, n\}$, which meets $U$. Hence $\overline{U} = Y$. The ascending open cover $\{U_n : n \in \mathbb{N}\}$, where $U_n = B \cup \{0, \dots, n\}$, has no finite subcover of $Y$, so $\overline{U}$ is not compact. Therefore $0$ has no open neighbourhood with compact closure. $\blacksquare$
