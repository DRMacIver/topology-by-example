---
value: false
status: lean
lean: TopologyByExample.SplitOriginHewittCorkscrew.not_urysohnSpace
---
Let $U$ and $V$ be any neighbourhoods of $p^+$ and $p^-$ in $Y$, and choose open subsets $U_0 \subseteq U$ and $V_0 \subseteq V$ with $p^+ \in U_0$ and $p^- \in V_0$. By the definition of the topology on $Y$, there exist $\varepsilon, \eta \in (0, 1/2]$ such that $Q^+(\varepsilon) \subseteq U_0 \cap H'$ and $Q^-(\eta) \subseteq V_0 \cap H'$.

Set $m = \min(\varepsilon, \eta) \in (0, 1/2]$ and $x_0 = m/2 > 0$. Because $x_0 > 0$, the point $z = \varphi(x_0, 2)$ lies in $H'$. For each $k \in \mathbb{N}$,
$$a_k = \varphi\left(x_0, 2 + \frac{m}{k + 2}\right) \in Q^+(\varepsilon) \subseteq U_0, \qquad b_k = \varphi\left(x_0, 2 - \frac{m}{k + 2}\right) \in Q^-(\eta) \subseteq V_0.$$
Because $(x_0, 2 \pm m/(k + 2)) \to (x_0, 2)$ in the open upper half-plane of $N$ and $\varphi : N \to H$ is continuous, both sequences converge to $z$ in $H'$, hence in $Y$. Therefore $z \in \overline{U_0} \cap \overline{V_0} \subseteq \overline{U} \cap \overline{V}$. Thus $p^+$ and $p^-$ have no neighbourhoods with disjoint closures, so $Y$ is not Urysohn. $\blacksquare$
