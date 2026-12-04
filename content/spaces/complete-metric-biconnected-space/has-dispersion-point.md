---
value: false
status: lean
lean: TopologyByExample.CompleteMetricBiconnected.not_hasDispersionPoint
lean_proof: TopologyByExample.CompleteMetricBiconnected.not_hasDispersionPoint required_pos_ch
---
As shown in the proof of [biconnectedness](biconnected.md), deleting any finite subset $E \subseteq X$ leaves $X \setminus E$ connected. In particular, for every point $p \in X$, the punctured space $X \setminus \{p\}$ is connected. Since the core $D \subseteq X$ is infinite, $X \setminus \{p\}$ contains infinitely many points and therefore cannot be [totally disconnected](../../properties/totally-disconnected.md). Hence $X$ has no dispersion point. $\blacksquare$
