---
value: true
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.uncountableJohnstone_locallyPathConnected
---
Every open set $U$ is itself path connected. Indeed, if $x \le y$ and $x \in U$, then $y \in U$ by upward closure and the two-value path $\gamma(0) = x$, $\gamma(t) = y$ ($t > 0$) stays inside $U$. Every point $z \in U$ is joined inside $U$ to $\infty_\gamma$ for all sufficiently large $\gamma < \omega_1$: if $z = (\alpha, \beta)$ then $z \le \infty_\gamma$ for $\gamma \ge \beta$, while if $z = \infty_\alpha$ then Scott-openness of $U$ gives $(\alpha, \beta) \in U$ for some $\beta < \omega_1$, joining $\infty_\alpha$ to $(\alpha, \beta)$ and thence to $\infty_\gamma$ for all $\gamma \ge \beta$. Choosing a common $\gamma$ joins any two points of $U$ inside $U$, so the space is [locally path connected](../../properties/locally-path-connected.md). $\blacksquare$
