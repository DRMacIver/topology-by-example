---
name: The closures of any two nonempty open sets meet
status: lean
lean: TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty
order: 2
---
## Statement

If $U$ and $V$ are nonempty open subsets of $X$, then $\overline{U} \cap \overline{V}$ is
nonempty.

## Proof

Choose $p \in U$ and $p' \in V$, and $\eta > 0$ with $N_\eta(p) \subseteq U$ and
$N_\eta(p') \subseteq V$. Let $\alpha \le \beta$ be the numbers $\pi_0(p)$ and $\pi_0(p')$ in
increasing order.

*There is a point $q \in X$ with $|\pi_0(q) - \alpha| < \eta$ and $|\pi_1(q) - \beta| < \eta$.*
The point $(u_0, v_0)$ of the real plane with $u_0 = (\alpha + \beta)/2$ and
$v_0 = \theta(\beta - \alpha)/2 \ge 0$ satisfies $u_0 - v_0/\theta = \alpha$ and
$u_0 + v_0/\theta = \beta$. Choose rationals $u$ with $|u - u_0| < \eta/2$ and $v$ with
$v_0 < v < v_0 + \theta\eta/2$. Then $v > 0$, so $q = (u, v) \in X$, and
$|v/\theta - v_0/\theta| < \eta/2$, so both projections of $q$ are within $\eta$ of $\alpha$ and
$\beta$ respectively.

Since $\pi_0(q)$ is within $\eta$ of $\alpha$, a projection of one of $p$ and $p'$, and
$\pi_1(q)$ is within $\eta$ of $\beta$, a projection of the other,
[$q$ lies in the closures of $N_\eta(p)$ and of $N_\eta(p')$](closure-of-neighbourhoods.md),
hence in $\overline{U} \cap \overline{V}$. $\blacksquare$
