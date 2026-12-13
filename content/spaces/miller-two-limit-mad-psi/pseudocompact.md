---
value: false
status: lean
lean: TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_pseudocompactSpace
lean_proof: "TopologyByExample.DispersionFedorchukMainClosures.MillerTwoLimitMadPsiClosures.not_pseudocompactSpace required_pos_ch"
---
Because Miller's biconnected set $M \subset \mathbb{R}^2$ is not compact, it is either unbounded or fails to be closed in $\mathbb{R}^2$. In the latter case, taking a point $q \in \overline{M} \setminus M$ and setting $r = \frac{1}{2}\operatorname{dist}(q, p_0)$, the function $x \mapsto \max(0, r - \operatorname{dist}(x, q)) / \operatorname{dist}(x, q)$ on $M^\circ$ vanishes near $p_0$ and therefore extends continuously by $0$ on the remainder to an unbounded continuous real-valued function. In the unbounded case, $x \mapsto \max(0, \operatorname{dist}(x, p_0) - 1)$ extends continuously by $0$ on the remainder to an unbounded function. Hence the space is not pseudocompact. $\blacksquare$
