---
value: false
status: lean
lean: TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
---
Write $h(x) = \sup x$. Every subset of the graph $\{(x, h(x))\}$ is closed. Split $\omega_1$ into
countably many disjoint stationary sets $A_n$, and let $F_n$ be the set of points $(x, h(x))$ with
$h(x) \in A_m$ for some $m \ge n$. The sets $F_n$ are closed, decrease, and have empty intersection.
Suppose $U_n \supseteq F_n$ are open. Each point $(x, h(x)) \in F_n$ has a box neighbourhood
$N(x, c(x)) \times V$ inside $U_n$, with $c(x)$ chosen for all $n$ at once. Build a strictly
increasing sequence $(f(\alpha))_{\alpha < \omega_1}$ with $f(\alpha)$ above $\alpha$, above
$h(s_\alpha)$ and above $c(s_\alpha)$, where $s_\alpha = \{f(\beta) : \beta < \alpha\}$. A
closing-off argument at a point $\delta$ of the stationary set $A_n$ shows that, for all large
$\gamma$, the points $(s_\beta, \gamma)$ lie in $U_n$ for all large $\beta$. Choosing $\gamma$ and
then $\beta$ above the countably many bounds gives a point in every $U_n$. So no such $U_n$ have
empty intersection, and the product is not countably metacompact. $\blacksquare$
