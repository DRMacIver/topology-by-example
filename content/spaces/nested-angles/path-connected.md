---
value: false
status: lean
lean: TopologyByExample.NestedAngles.not_pathPreconnectedSpace
---
Let $W = \{(x, y) : y(x + 2) < 1\}$, an open subset of the plane containing the axis.

*$W$ meets no segment $S_n$.* A point of $S_n$ is $(x, y)$ with $y = 1 - x/(n + 1)$ and
$0 \le x \le n$. Then
$$(n + 1)\bigl(y(x + 2) - 1\bigr) = (n + 1 - x)(x + 2) - (n + 1) = (n + 1)(x + 1) - x(x + 2),$$
and since $n + 1 \ge x + 1 > 0$ this is at least $(x + 1)^2 - x(x + 2) = 1 > 0$. So
$y(x + 2) > 1$.

*A connected subset of $X \cap W$ lies on one horizontal line.* The points of $X \cap W$ lie on the
half-lines or the axis, so their ordinates lie in the countable set
$T = \{0\} \cup \{1/(n + 1) : n \ge 1\}$. The ordinate is continuous, so it maps a connected subset
$C$ of $X \cap W$ onto a connected subset of $\mathbb{R}$, an interval, contained in $T$; an interval
with more than one point is uncountable, so the ordinate is constant on $C$.

Now suppose that $\gamma : [0, 1] \to X$ is a path from the origin to $a = (0, 1)$. The set
$Z = \{t : \gamma(t) \text{ has ordinate } 0\}$ is closed, and it contains $0$. It is also open: if
$t \in Z$, then $\gamma(t) \in W$, so some interval $J$ open in $[0, 1]$ around $t$ is mapped into
$W$; then $\gamma(J)$ is a connected subset of $X \cap W$ containing $\gamma(t)$, so all its points
have ordinate $0$, and $J \subseteq Z$. Since $[0, 1]$ is connected, $Z = [0, 1]$; but $\gamma(1) = a$
has ordinate $1$. This is a contradiction. $\blacksquare$
