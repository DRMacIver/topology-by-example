---
value: false
status: lean
lean: TopologyByExample.RudinDowker.not_completelyNormalSpace
references:
- source: mathse-5013612
  locator: answer by Jakobian, 20 December 2024
---
Consider the subspace $Y \subseteq X$ consisting of all points $x \in X$ such that $x(n) = \omega_1$ for every $n \notin \{2, 3\}$, $x(2) < \omega_2$, and $x(3) \le \omega_2$. Identify each point $x \in Y$ with the pair $(a, b) = (x(2), x(3))$, so that
$$
Y = \{(a, b) : a < \omega_2,\ b \le \omega_2,\ \operatorname{cf}(a) > \aleph_0,\ \operatorname{cf}(b) > \aleph_0\}.
$$
Every such pair indeed defines a point of $X$, because $a < \omega_2$, $b \le \omega_2 < \omega_3$, and every coordinate has cofinality at most $\aleph_2 < \aleph_3$.

In $Y$, let $D = \{(a, a) \in Y\}$ be the diagonal and $E = \{(a, \omega_2) \in Y\}$ be the top edge. Since $a < \omega_2$ on $Y$, the sets $D$ and $E$ are disjoint. Both are closed in $Y$: for $(a, b) \in Y \setminus D$, raising the lower bound of the larger of the two coordinates to the smaller coordinate gives a basic box separating $(a, b)$ from $D$; for $(a, b) \in Y \setminus E$, we have $b < \omega_2$, so the box $(0, x]$ misses $E$.

Suppose $U$ and $V$ are disjoint open subsets of $Y$ with $D \subseteq U$ and $E \subseteq V$. For each ordinal $\alpha < \omega_2$ with $\operatorname{cf}(\alpha) = \aleph_1$, the diagonal point $(\alpha, \alpha)$ belongs to $U$, so there is a basic box around it whose intersection with $Y$ lies in $U$. Let $f(\alpha) < \alpha$ be the maximum of the second- and third-coordinate lower bounds of that box; then every point $(c, d) \in Y$ with $f(\alpha) < c \le \alpha$ and $f(\alpha) < d \le \alpha$ belongs to $U$.

A subset of $\omega_2$ is *closed unbounded* if it is unbounded in $\omega_2$ and contains the supremum of every nonempty subset bounded below $\omega_2$; a subset of $\omega_2$ is *stationary* if it meets every closed unbounded subset of $\omega_2$. The set $S = \{\alpha < \omega_2 : \operatorname{cf}(\alpha) = \aleph_1\}$ is stationary: given any closed unbounded $C \subseteq \omega_2$, recursively choose a strictly increasing sequence $(\alpha_\xi)_{\xi < \omega_1}$ in $C$; since $\omega_2$ is regular, its supremum lies below $\omega_2$, belongs to $C$ by closedness, and has cofinality $\aleph_1$. Since $f(\alpha) < \alpha$ for all $\alpha \in S$, Fodor's pressing-down lemma yields an ordinal $\gamma < \omega_2$ such that $S_\gamma = \{\alpha \in S : f(\alpha) = \gamma\}$ is stationary, and in particular unbounded in $\omega_2$.

Set $b = \gamma + \omega_1$. Then $\gamma < b < \omega_2$ and $\operatorname{cf}(b) = \aleph_1$, so $(b, \omega_2) \in E \subseteq V$. Choose a basic box around $(b, \omega_2)$ whose intersection with $Y$ lies in $V$, and let $\delta < \omega_2$ be its third-coordinate lower bound. Since $S_\gamma$ is unbounded in $\omega_2$, pick $\alpha \in S_\gamma$ with $\alpha > \max(b, \delta)$. Then $(b, \alpha) \in Y$, and $f(\alpha) = \gamma < b < \alpha$ gives $(b, \alpha) \in U$, while $\delta < \alpha < \omega_2$ gives $(b, \alpha) \in V$, a contradiction. Thus the subspace $Y$ is not normal, so $X$ is not [completely normal](../../properties/completely-normal.md). $\blacksquare$
