---
value: true
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_semiregularSpace
lean_proof: TopologyByExample.CorkscrewMillerMainClosures.millerArensSquare_semiregularSpace required_pos_ch
---
We show that the regular open sets form a base for $X$.

*Points of $M^{\circ}$.* Given $z \in M^{\circ}$ and an open neighbourhood $W$ of $z$ in $X$, choose $\varepsilon > 0$ so that $B_M(z, \varepsilon) \subseteq W \cap M^{\circ}$, and set $\delta = \min(\varepsilon / 2, d(z, p_0) / 3) > 0$. The closure of $B_M(z, \delta)$ in $X$ misses $D$ (being separated from $D$ by the collar $C(D, \delta, 1)$) and lies inside $B_M(z, \varepsilon) \subseteq W$. Thus $\operatorname{int}(\overline{B_M(z, \delta)})$ is a regular open neighbourhood of $z$ contained in $W$.

*Points of $D$.* Given $d \in D$ and an open neighbourhood $W$ of $d$ in $X$, choose an open $U \subseteq D$ with $d \in U$ and $\varepsilon, s > 0$ ($s \le 1$) such that $C(U, \varepsilon, s) \subseteq W$. Because $D$ is semiregular, there is a regular open set $U' \subseteq D$ with $d \in U' \subseteq U$. Set $V = C(U', \varepsilon/2, s/2)$. On $D$, $\overline{V} \cap D = \overline{U'}_D$, so $\operatorname{int}(\overline{V}) \cap D \subseteq \operatorname{int}_D(\overline{U'}_D) = U'$. On $M^{\circ}$, every point of $\overline{V} \cap M^{\circ}$ lies within $\varepsilon/2 < \varepsilon$ of $p_0$ and in a closed slot ball of scale $s/2 < s$ for some $d_n \in U'$, hence belongs to $C(U', \varepsilon, s)$. Therefore $\operatorname{int}(\overline{V})$ is a regular open neighbourhood of $d$ contained in $C(U', \varepsilon, s) \subseteq W$. $\blacksquare$
