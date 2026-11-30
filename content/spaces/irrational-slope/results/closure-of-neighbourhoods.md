---
name: The closure of a basic neighbourhood contains strips
status: lean
lean: TopologyByExample.IrrationalSlope.mem_closure_nhd
order: 1
---
## Statement

Let $p, q \in X$, $\varepsilon > 0$ and $i, j \in \{0, 1\}$. If
$|\pi_j(q) - \pi_i(p)| < \varepsilon$, then $q$ lies in the closure of $N_\varepsilon(p)$.

So $\overline{N_\varepsilon(p)}$ contains every point of $X$ in the four open strips of slopes
$\pm\theta$ over the intervals of radius $\varepsilon$ about $\pi_0(p)$ and $\pi_1(p)$.

## Proof

Let $\delta > 0$. The open intervals of radius $\delta$ about $\pi_j(q)$ and of radius
$\varepsilon$ about $\pi_i(p)$ meet, since their centres are less than $\varepsilon$ apart, and
their intersection is an open interval, so it contains a rational number $r$. The axis point
$(r, 0)$ lies in $N_\delta(q)$ and in $N_\varepsilon(p)$. So every basic neighbourhood of $q$
meets $N_\varepsilon(p)$. $\blacksquare$
