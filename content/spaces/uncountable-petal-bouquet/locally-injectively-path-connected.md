---
value: true
status: lean
lean: TopologyByExample.UncountablePetalBouquet.locallyInjectivelyPathConnectedSpace
---
## Proof

Let $x \in X$ and let $U \subseteq X$ be an open neighbourhood of $x$. We find an open [injectively path connected](../../properties/injectively-path-connected.md) neighbourhood $V$ of $x$ with $V \subseteq U$.

*Case $x = \infty$.* The complement $K = Y \setminus U$ is compact in $Y$, so its projection onto $\omega_1$ is a finite subset $F \subseteq \omega_1$. For each $\alpha \in F$, the set $\{r \in (0, 1] : (\alpha, r) \in K\}$ is a compact subset of $(0, 1]$, so if it is nonempty it attains a minimum $m_\alpha > 0$; set $\delta_\alpha = m_\alpha$ when nonempty and $\delta_\alpha = 1$ otherwise. Let $\delta = \min(\{1\} \cup \{\delta_\alpha : \alpha \in F\}) > 0$. Then $W(F, \delta) \subseteq U$. Moreover, $Y \setminus W(F, \delta) = \bigcup_{\alpha \in F} (\{\alpha\} \times [\delta, 1])$ is a finite union of compact closed subsets of $Y$, so $W(F, \delta)$ is open in $X$. Because every radial arc $\gamma_{\alpha, r}$ (defined on the [injectively path connected](injectively-path-connected.md) page) satisfies $t r \le r$, and every convex combination of two numbers in $(0, \delta)$ stays in $(0, \delta)$, the same four cases as on the [injectively path connected](injectively-path-connected.md) page join any two distinct points of $W(F, \delta)$ by an injective path staying inside $W(F, \delta)$. Thus $W(F, \delta)$ is an open injectively path connected neighbourhood of $\infty$ inside $U$.

*Case $x = (\alpha, r) \in Y$.* Since $\{\alpha\} \times (0, 1]$ is open in $X$, there is $\varepsilon > 0$ such that $V = \{\alpha\} \times ((r - \varepsilon, r + \varepsilon) \cap (0, 1])$ is an open neighbourhood of $x$ contained in $U$. Because $(r - \varepsilon, r + \varepsilon) \cap (0, 1]$ is a convex interval in $(0, 1]$, any two distinct points of $V$ are joined within $V$ by the linear segment between them, so $V$ is injectively path connected. $\blacksquare$
