---
value: true
status: lean
lean: TopologyByExample.MichaelLine.instZeroDimensionalSpace
---
We show that every point has a neighbourhood base of sets that are both open and
closed.

*Singletons of irrationals.* For irrational $x$ the set $\{x\}$ is open. It is
also closed: the complement of a point is open in the Euclidean topology, hence
in $M$. So $\{\{x\}\}$ is a neighbourhood base of open and closed sets at $x$.

*Intervals with irrational endpoints.* Let $a < b$ be irrational. The interval
$(a, b)$ is open in the Euclidean topology, hence in $M$. Its complement is the
union of the Euclidean open sets $(-\infty, a)$ and $(b, \infty)$ and the set
$\{a, b\}$ of irrationals, all open in $M$; so $(a, b)$ is also closed.

*Rational points.* Let $q$ be rational and $U$ a neighbourhood of $q$, so that
$(q - \varepsilon, q + \varepsilon) \subseteq U$ for some $\varepsilon > 0$. The
irrationals are dense in $\mathbb{R}$, so there are irrationals
$a \in (q - \varepsilon, q)$ and $b \in (q, q + \varepsilon)$, and then
$q \in (a, b) \subseteq U$ with $(a, b)$ open and closed. $\blacksquare$
