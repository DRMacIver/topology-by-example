---
value: true
status: lean
lean: instance
---
## Proof

We show that every open neighbourhood $U$ of any point $u \in X^*$ contains an injectively path connected open neighbourhood of $u$.

*Case $u = \infty$.* We show $U$ itself is injectively path connected. For any $(x, h) \in U \cap (\mathbb{R}^{\mathbb{N}} \times S)$, the slice $\{z \in \mathbb{R}^{\mathbb{N}} : (z, h) \in U\}$ is open and contains a basic open cylinder restricting only a finite set of coordinates $F$. For any coordinate $m \notin F$, the entire coordinate ray $\gamma_{x, h, m}(s) = (x + \frac{s}{1 - s} e_m, h)$ ($s < 1$), $\gamma_{x, h, m}(1) = \infty$, lies in $U$ and is a continuous injective path from $(x, h)$ to $\infty$. For distinct finite points $(x, h_1), (y, h_2) \in U$, choosing $m_1, m_2$ outside their respective finite sets of restricted coordinates—and also distinct from a coordinate $k_0$ where $x_{k_0} \ne y_{k_0}$ when $h_1 = h_2$—yields rays in $U$ that are disjoint on $[0, 1)$, so concatenating $\gamma_{x, h_1, m_1}$ with the reverse of $\gamma_{y, h_2, m_2}$ produces an injective path in $U$.

*Case $u = (x, h) \in \mathbb{R}^{\mathbb{N}} \times S$.* The open set $U \cap (\mathbb{R}^{\mathbb{N}} \times S)$ contains a product $B \times W$, where $B \subseteq \mathbb{R}^{\mathbb{N}}$ is a finite intersection of coordinate open balls around $x$ (hence open and convex) and $W \subseteq S$ is an open injectively path connected neighbourhood of $h$ (a star neighbourhood $\{p\} \cup \bigcup_{\alpha \in C} (\{\alpha\} \times (0, \varepsilon_\alpha)) \cup \bigcup_{\alpha \notin C} J_\alpha$ if $h = p$, or an open interval on the spine if $h = (\alpha, t)$). The product $B \times W$ is open in $X^*$ and injectively path connected: distinct points $(x_1, h_1)$ and $(x_2, h_2)$ are joined by $r \mapsto ((1 - r) x_1 + r x_2, h_1)$ if $h_1 = h_2$, and by $r \mapsto ((1 - r) x_1 + r x_2, \gamma(r))$ for an injective path $\gamma$ from $h_1$ to $h_2$ in $W$ if $h_1 \ne h_2$. $\blacksquare$
