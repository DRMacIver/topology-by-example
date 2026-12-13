---
value: false
status: lean
lean: TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.not_pseudocompactSpace
lean_proof: TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.not_pseudocompactSpace required_pos_diamond
---
Miller’s biconnected set $M$ is dense in the compact bucket-handle continuum $K \subseteq \mathbb{R}^2$ but is not all of $K$ (since $M$ is not completely metrizable and therefore not compact). Pick $q \in K \setminus M$. The function $f(x, y) = 1 / d(x, q)$ is continuous on $X(D)$ because $x \in M$ never equals $q$. Since $M$ is dense in $K$, points $x \in M \setminus \{p\}$ come arbitrarily close to $q$, so $f(x, g(x))$ takes arbitrarily large values. Hence $X(D)$ is not pseudocompact. $\blacksquare$
