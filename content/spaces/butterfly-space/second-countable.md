---
value: false
status: lean
lean: TopologyByExample.Butterfly.not_secondCountableTopology
---
Suppose that $\mathcal{B}$ is a countable base. For each $x \in \mathbb{R}$ choose
$V_x \in \mathcal{B}$ with $(x, 0) \in V_x \subseteq B_1(x)$. As $\mathcal{B}$ is countable and
$\mathbb{R}$ is not, there is a $V \in \mathcal{B}$ such that $S = \{x : V_x = V\}$ is uncountable.

Some $x \in S$ is a limit from the right of points of $S$: for every $\delta > 0$ there is
$y \in S$ with $x < y < x + \delta$. Otherwise each $x \in S$ has a $\delta_x > 0$ with
$S \cap (x, x + \delta_x) = \emptyset$; the intervals $(x, x + \delta_x)$, $x \in S$, are then
pairwise disjoint (if $x < x'$ are in $S$, then $x' \ge x + \delta_x$), and each contains a rational
number, so $S$ would be countable.

Fix such an $x$. The set $V = V_x$ is open and contains $(x, 0)$, so it contains a bow-tie
$B_\delta(x)$ with $\delta > 0$. Choose $y \in S$ with $x < y < x + \delta$, and let
$t = \delta (y - x)/2 > 0$. The point $(y, t)$ lies in $W_\delta(x)$, since $|y - x| < \delta$ and
$t < \delta |y - x|$. So $(y, t) \in V = V_y \subseteq B_1(y)$. But $(y, t) \ne (y, 0)$, and
$(y, t) \notin W_1(y)$, since $t < 1 \cdot |y - y| = 0$ fails. This contradiction shows that $X$ has
no countable base. $\blacksquare$
