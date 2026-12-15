---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_extremallyDisconnected
---
Let $P = \{a_0, a_1, b_0, b_1\}$ be the factor homeomorphic to the
[pseudocircle](../pseudocircle/index.md). It is not extremally disconnected: the closure of the
open point $b_0$ is $\{a_0, a_1, b_0\}$, which is not open since every open set containing $a_0$
contains $b_1$.

The projection $\pi : \mathcal{B} \to P$ is a continuous open surjection, and extremal
disconnectedness passes along such maps: for $U$ open in $P$, openness of $\pi$ gives
$\overline{\pi^{-1}(U)} = \pi^{-1}(\overline{U})$, so if $\mathcal{B}$ were extremally
disconnected, $\pi^{-1}(\overline{U})$ would be open and so would its image $\overline{U}$. Hence
$\mathcal{B}$ is not extremally disconnected. $\blacksquare$
