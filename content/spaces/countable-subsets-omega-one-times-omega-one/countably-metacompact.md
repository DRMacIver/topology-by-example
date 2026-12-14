---
value: false
status: lean
lean: TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
---
Write $N(x, \alpha)$ for the basic neighbourhoods of the first factor and $h(x) = \sup x$.

*Every subset $F$ of the graph $\{(x, h(x))\}$ is closed.* Given $(x, a) \notin F$, let $c = \max(a, h(x))$ and let $V$ be $[0, a]$ with the at most one point $z$ such that $(x, z) \in F$ removed. If $(y, z') \in F$ lies in $N(x, c) \times V$, then $h(y) = z' \le a \le c$, so $x$ and $y$ agree on $[0, c]$, which contains both of them; hence $y = x$, contrary to the choice of $V$. So $N(x, c) \times V$ is a neighbourhood of $(x, a)$ missing $F$.

Split $\omega_1$ into countably many disjoint stationary sets $A_0, A_1, \dots$, and let $F_n$ be the set of points $(x, h(x))$ with $h(x) \in A_m$ for some $m \ge n$. The sets $F_n$ are closed and decrease, and their intersection is empty because the sets $A_m$ are disjoint. Suppose that open sets $U_n \supseteq F_n$ are given. For each $x$ and each $n$ with $h(x) \in A_n$ there are $r(x, n) < \omega_1$ and a neighbourhood $V$ of $h(x)$ with $N(x, r(x, n)) \times V \subseteq U_n$; let $c(x) < \omega_1$ bound all the countably many $r(x, n)$.

Define $f : \omega_1 \to \omega_1$ by recursion: with $s_\alpha = \{f(\beta) : \beta < \alpha\}$, let $f(\alpha)$ be an ordinal above $\alpha$, $h(s_\alpha)$ and $c(s_\alpha)$. Then $f$ is strictly increasing, and for $\alpha \le \beta$ the elements of $s_\beta \setminus s_\alpha$ all exceed $c(s_\alpha)$, so $s_\beta \in N(s_\alpha, c(s_\alpha))$.

*Claim: for each $n$ there is $a_n$ such that for every $\gamma > a_n$ we have $(s_\beta, \gamma) \in U_n$ for all sufficiently large $\beta$.* Otherwise, for each $a$ there is $g(a) > a$ such that $(s_\beta, g(a)) \notin U_n$ for arbitrarily large $\beta$. The ordinals $\delta$ with $f(a), g(a) < \delta$ for all $a < \delta$ form a closed unbounded set, so a nonzero one of them, $\delta$, lies in the stationary set $A_n$. Then $h(s_\delta) = \delta$, so $(s_\delta, \delta) \in F_n$, and there is $a < \delta$ with $N(s_\delta, c(s_\delta)) \times (a, \delta] \subseteq U_n$. Now $g(a) \in (a, \delta)$, and for all $\beta \ge \delta$ we have $s_\beta \in N(s_\delta, c(s_\delta))$, so $(s_\beta, g(a)) \in U_n$, contradicting the choice of $g(a)$.

Choose $\gamma$ above every $a_n$, then $\beta$ large enough for each of the countably many $n$. The point $(s_\beta, \gamma)$ lies in every $U_n$. So no open sets containing the $F_n$ have empty intersection, and the product is not [countably metacompact](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$
