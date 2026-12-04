---
value: true
status: lean
lean: TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
---
We show first that $B$ is locally path connected, and then that the final topology on $X$ inherits local path connectedness from $B$ and $T$.

*Claim 1: $B$ is locally path connected.* Fix $z_0 \in S^1$ and $r \in (0, 1]$. For every $z \in S^1$ with $|z - z_0| < 1$, writing $w = z_0^{-1} z$ gives $|w - 1|^2 = 2 - 2 \operatorname{Re} w < 1$, so $\operatorname{Re} w > 1/2 > 0$ and $z = z_0 e^{i \alpha(z_0, z)}$ where $\alpha(z_0, z) = \arcsin(\operatorname{Im}(z_0^{-1} z)) \in (-\pi/2, \pi/2)$. Since $|z_0 e^{i\theta} - z_0|^2 = 2 - 2\cos\theta$ is strictly increasing in $|\theta|$ on $[0, \pi/2]$, linear interpolation of $\alpha(z_0, \cdot)$ between two points of the ball $\{z \in S^1 : |z - z_0| < r\}$ stays inside that ball and is injective whenever the endpoints are distinct.

Given any $n \in \mathbb{N}$ and $z \in S^1 \setminus \{q_n\}$ both within distance $1$ of $z_0$, define $\gamma : I \to B$ by $\gamma(0) = t_n$ and $\gamma(s) = z_0 e^{i((1-s)\alpha(z_0, q_n) + s\alpha(z_0, z))}$ for $s > 0$. This map is continuous at $s > 0$ (since $S^1 \hookrightarrow B$ is continuous) and at $s = 0$ (since $\gamma(s) \ne q_n$ for all $s > 0$ and $\pi(\gamma(s)) \to q_n$ as $s \to 0$). Now let $O \subseteq B$ be an open neighbourhood of $b \in B$, choose $\varepsilon > 0$ from the definition of openness at $b$, and put $r = \min(\varepsilon, 1)$.

- If $b = z_0 \in S^1 \setminus \{q_n : n \in \mathbb{N}\}$, then $V = \{y \in B : |\pi(y) - z_0| < r\} \subseteq O$ is an open neighbourhood of $b$. Every $z \in S^1 \cap V$ joins to $z_0$ along the short circle arc in $V$, and every $t_m \in V$ joins to $z_0$ via the path $\gamma$ above, so $V$ is path connected.
- If $b = q_{n_0}$, then $V = \{y \in B : |\pi(y) - q_{n_0}| < r\} \setminus \{t_{n_0}\} \subseteq O$ is open (as $B$ is T₁). Every $z \in S^1 \cap V$ joins to $q_{n_0}$ in $S^1 \cap V$, and every $t_m \in V$ has $m \ne n_0$ (so $q_m \ne q_{n_0}$) and joins to $q_{n_0}$ in $V$ via $\gamma$.
- If $b = t_{n_0}$, then $V = \{y \in B : |\pi(y) - q_{n_0}| < r\} \setminus \{q_{n_0}\} \subseteq O$ is open. Every $z \in S^1 \cap V$ satisfies $z \ne q_{n_0}$ and joins to $t_{n_0}$ in $V$ via $\gamma$. For any $t_m \in V$ with $m \ne n_0$, putting $\alpha = \alpha(q_{n_0}, q_m) \ne 0$ and $w = q_{n_0} e^{i\alpha/2} \in S^1 \cap V$ yields a midpoint $w \notin \{q_{n_0}, q_m\}$ that joins to both $t_{n_0}$ and $t_m$ in $V$ (along $(1-s)\alpha + s(\alpha/2) = (1 - s/2)\alpha \ne 0$, avoiding $q_{n_0}$). Thus $V$ is path connected.

*Claim 2: $X$ is locally path connected.* Let $O \subseteq X$ be an open neighbourhood of $x \in X$, and let $C = \{y \in X : x \text{ and } y \text{ are joined by a path in } O\}$. Then $x \in C \subseteq O$, and $C$ is path connected (truncating any path in $O$ from $x$ to $y$ keeps its image in $C$). We check that $C$ is open in $X$:

- For any $b \in \iota^{-1}(C)$, we have $\iota(b) \in O$, so $\iota^{-1}(O)$ is an open neighbourhood of $b$ in $B$. By Claim 1 there is a path-connected neighbourhood $V \subseteq \iota^{-1}(O)$ of $b$ in $B$. Every $b' \in V$ joins to $b$ in $V$, hence $\iota(b')$ joins to $\iota(b)$ in $O$ and therefore to $x$ in $O$, giving $V \subseteq \iota^{-1}(C)$. Thus $\iota^{-1}(C)$ is open in $B$.
- For any $i \in J$ and $w \in c_i^{-1}(C)$, the same argument using [local path connectedness of $T$](../bernstein-niemytzki-corkscrew/locally-path-connected.md) gives a path-connected neighbourhood $V \subseteq c_i^{-1}(O)$ of $w$ in $T$ with $V \subseteq c_i^{-1}(C)$. Thus $c_i^{-1}(C)$ is open in $T$.

Hence $C$ is an open path-connected neighbourhood of $x$ contained in $O$, so $X$ is locally path connected. $\blacksquare$
