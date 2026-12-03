---
value: false
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.not_extremallyDisconnected
---
## Proof

Fix $x \in \mathbb{Z}^{\omega_1}$ and consider the open ray $U = \{y : x < y\}$. For every countable ordinal $\alpha < \omega_1$, increasing coordinate $\alpha$ of $x$ by $1$ produces a point in $C_\alpha(x) \cap U$. Since [the cylinders form a neighbourhood base](zero-dimensional.md), $x$ belongs to $\overline{U}$. Because $\{y : x \le y\}$ is closed and contains $U$, we have $\overline{U} \subseteq \{y : x \le y\}$. However, decreasing coordinate $\alpha$ of $x$ by $1$ produces a point $z \in C_\alpha(x)$ with $z < x$, so no cylinder $C_\alpha(x)$ lies in $\overline{U}$. Hence $\overline{U}$ is not a neighbourhood of $x$ and is not open. $\blacksquare$
