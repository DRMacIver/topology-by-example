---
name: The closures of neighbourhoods of the two corners meet
status: lean
lean: TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
order: 1
---
## Statement

If $U$ is a neighbourhood of $L$ and $V$ a neighbourhood of $R$, then
$\overline{U} \cap \overline{V}$ is nonempty.

## Proof

Choose $\varepsilon, \delta > 0$ with $U_\varepsilon(L) \subseteq U$ and $U_\delta(R) \subseteq V$,
and let $y = \tfrac12 \min(\varepsilon, \delta, 1)$. The point $m = (\tfrac12, y)$ lies in $S$. Every
basic neighbourhood $U_\eta(m)$ contains the point $(t, y)$ for $t$ slightly less than $\tfrac12$
(precisely $t = \max(\tfrac14, \tfrac12 - \eta/2)$), which lies in $U_\varepsilon(L)$ since
$t < \tfrac12$ and $y < \varepsilon$; and likewise the point $(t', y)$ with
$t' = \min(\tfrac34, \tfrac12 + \eta/2)$, which lies in $U_\delta(R)$. So $m$ lies in the closures
of $U_\varepsilon(L)$ and of $U_\delta(R)$, and hence in $\overline{U} \cap \overline{V}$.
$\blacksquare$
