---
value: false
status: lean
lean: TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_countablyTightSpace_pi_nat
---
The square $X \times X$ embeds into $X^{\mathbb{N}}$ via $(a, b) \mapsto (a, b, b, \dots)$, and countable tightness is hereditary, so it suffices to show that $X \times X$ does not have countable tightness. Consider the set $\Delta = \{((x, y), (y, x)) : x, y \in \mathbb{R}\} \subseteq X \times X$.

Given any basic open neighbourhood $U \times V$ of $(v, v)$, for each $n \in \mathbb{N}$ the set $\{y \in \mathbb{R} : (y, n) \notin V\}$ is finite, so the union over $n \in \mathbb{N}$ is countable. Since $\mathbb{R}$ is uncountable, choose $y \in \mathbb{R}$ outside this union; then $(y, n) \in V$ for every $n \in \mathbb{N}$. Because $\{x \in \mathbb{R} : (x, y) \notin U\}$ is finite, there exists $n \in \mathbb{N}$ with $(n, y) \in U$, giving $((n, y), (y, n)) \in (U \times V) \cap \Delta$. Thus $(v, v) \in \overline{\Delta}$.

Now let $C \subseteq \Delta$ be countable, and put $S = \{(x, y) \in \mathbb{R}^2 : ((x, y), (y, x)) \in C\}$. The projections $X_S = \pi_1(S)$ and $Y_S = \pi_2(S)$ are countable, so there exist injections $f : X_S \to \mathbb{N}$ and $g : Y_S \to \mathbb{N}$. Define
$$U = X \setminus \{(x, y) : (x, y) \in S \text{ and } f(x) \le g(y)\}, \qquad V = X \setminus \{(y, x) : (x, y) \in S \text{ and } g(y) < f(x)\}.$$
For each $y \in \mathbb{R}$, at most $g(y) + 1$ points $x$ satisfy $(x, y) \in S$ and $f(x) \le g(y)$, so $U$ is an open neighbourhood of $v$; similarly, for each $x \in \mathbb{R}$, at most $f(x)$ points $y$ satisfy $(x, y) \in S$ and $g(y) < f(x)$, so $V$ is an open neighbourhood of $v$. By construction $(U \times V) \cap C = \emptyset$, so $(v, v) \notin \overline{C}$. $\blacksquare$
