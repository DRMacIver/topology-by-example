---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.KnasterOmegaOneBouquet.not_seqCompactSpace
---
## Proof

Fix an endpoint $e$ of the Cantor set, and pick a sequence of rational heights $q_n \in (\sqrt{2}/4, \sqrt{2}/4 + 1/(n + 10)) \subseteq (0, 1/2)$ converging to $\sqrt{2}/4$. In the petal at $0 \in \omega_1$, the points $z_n = ((1 - 2q_n)e + q_n, q_n) \in K^\circ$ form a sequence whose planar coordinates converge to $p = ((1 - \sqrt{2}/2)e + \sqrt{2}/4, \sqrt{2}/4)$. Because $p$ has second coordinate $\sqrt{2}/4 \in (0, 1/2)$, any subsequence of $(z_n)$ stays bounded away from both the apex and the base, and cannot converge to a point in any other petal. If a subsequence converged to a point $w$ in petal $0$, then $w$ would have planar coordinates $p$, forcing $w$ to lie on the leg above the endpoint $e$ at irrational height $\sqrt{2}/4$, which is impossible since endpoint legs of the Knaster–Kuratowski fan contain only rational heights. Hence $(z_n)$ has no convergent subsequence, so the bouquet is not sequentially compact. $\blacksquare$
