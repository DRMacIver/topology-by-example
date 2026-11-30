---
name: The closures of neighbourhoods of the two origins meet
order: 1
status: lean
lean: TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty
---
## Statement

For every neighbourhood $U$ of $0$ and every neighbourhood $W$ of $0^*$, the closures
$\overline{U}$ and $\overline{W}$ meet.

## Proof

The sets contain $V_r$ and $V_s^*$ for some $r, s > 0$. Let $\rho = \min(r, s)/2$ and
$a = (\rho, 0)$, a point of the $x$-axis other than $0$. A neighbourhood of $a$ contains a disc
$B(a, \delta)$, which contains the point $(\rho, \varepsilon)$ with $\varepsilon = \min(\delta, \rho)/2$;
this point lies in $H^+ \cap B(r)$, so in $V_r \subseteq U$. So $a \in \overline{U}$, and likewise,
using $(\rho, -\varepsilon)$, $a \in \overline{W}$. $\blacksquare$
