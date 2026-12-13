---
value: false
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.lexOmegaOneIntTop_not_extremallyDisconnected
---
The set $U = \{(\alpha, 0) : \alpha < \omega_1\}$ is open because every point of $\omega_1 \times \mathbb{Z}$ is isolated. Every neighbourhood of $\top$ meets $U$ (since it contains all $(\alpha, 0)$ for $\alpha$ above a countable bound), whereas every point $(\alpha, n)$ with $n \ne 0$ is isolated outside $U$; thus $\overline{U} = U \cup \{\top\}$. If $\overline{U}$ were open, it would contain all $(\alpha, 1)$ for $\alpha$ above some countable ordinal $\beta$, which is impossible since $(\beta + 1, 1) \notin \overline{U}$. Hence the space is not [extremally disconnected](../../properties/extremally-disconnected.md). $\blacksquare$
