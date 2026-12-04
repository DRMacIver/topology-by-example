---
value: false
status: lean
lean: TopologyByExample.SplitOriginHewittBernsteinTPD.not_urysohnSpace
---
Let $U$ and $V$ be any neighbourhoods of $p^+$ and $p^-$ in $Y$, and choose open subsets $U_0 \subseteq U$ and $V_0 \subseteq V$ with $p^+ \in U_0$ and $p^- \in V_0$. By the definition of the topology on $Y$, there exist $\varepsilon, \eta \in (0, 1/2]$ such that $Q^+(\varepsilon) \subseteq U_0 \cap H'$ and $Q^-(\eta) \subseteq V_0 \cap H'$.

Set $m = \min(\varepsilon, \eta) \in (0, 1/2]$. The closed horizontal segment
$$S = [x_0 + m/3, x_0 + 2m/3] \times \{y_0\}$$
is a nondegenerate closed connected subset of $\mathbb{R}^2$, so by definition of the Bernstein connected set $B$ there exists a point $q = (q_1, y_0) \in S \cap B$. Because $y_0 > 1 > 0$, we have $q \in L$, and because $q_1 \ge x_0 + m/3 > x_0$, the point $z = \varphi(q)$ lies in $H'$.

We show that $z \in \overline{U_0} \cap \overline{V_0}$. Let $W \subseteq Y$ be any open neighbourhood of $z$. Then $W \cap H'$ is open in $H'$, so there is an open set $G \subseteq \mathbb{R}^2$ containing $q$ such that every point $q' \in G \cap B \cap (\mathbb{R} \times (0, \infty))$ with $q'_1 \ne x_0$ satisfies $\varphi(q') \in W$. Pick $\delta > 0$ with $B_\infty(q, \delta) \subseteq G$ and let $t = \min(\delta/2, m/2) > 0$. Then $(q_1, y_0 + t)$ lies in the open set $G \cap ((x_0, x_0 + \varepsilon) \times (y_0, y_0 + \varepsilon))$, which therefore meets $B$ at a point $q^+$ by density of $B$. Then $\varphi(q^+) \in W \cap Q^+(\varepsilon) \subseteq W \cap U_0$, proving $z \in \overline{U_0}$. Symmetrically, $(q_1, y_0 - t) \in G \cap ((x_0, x_0 + \eta) \times (y_0 - \eta, y_0))$ yields a point $q^- \in B$ with $\varphi(q^-) \in W \cap Q^-(\eta) \subseteq W \cap V_0$, proving $z \in \overline{V_0}$.

Therefore $z \in \overline{U_0} \cap \overline{V_0} \subseteq \overline{U} \cap \overline{V}$. Thus $p^+$ and $p^-$ have no neighbourhoods with disjoint closures, so $Y$ is not Urysohn. $\blacksquare$
