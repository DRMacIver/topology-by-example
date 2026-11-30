---
name: The infinite cage is a $G_\delta$ subset of space
status: lean
lean: TopologyByExample.InfiniteCage.isGδ_cage
order: 2
---
## Statement

The set $X$ is a $G_\delta$ subset of $\mathbb{R}^3$.

## Proof

Let $T = \{0\} \cup \{1/n : n \ge 1\}$, a compact subset of $\mathbb{R}$. If $F$ is a closed subset of
$\mathbb{R}^3 \times \mathbb{R}$, then the set of $p$ with $(p, s) \in F$ for some $s \in T$ is closed:
if $p$ is not in it, each $(p, s)$ with $s \in T$ has a product neighbourhood $U_s \times V_s$
missing $F$, finitely many $V_s$ cover $T$, and the intersection of the corresponding $U_s$ is a
neighbourhood of $p$ missing the set. Consider the three sets
$$\begin{aligned}
P &= \{(x, y, z) : x \in T,\ y \ge 0,\ xy \le 3,\ z = 0\},\\
Q &= \{(x, y, z) : \text{for some } s \in T,\ ys = 2,\ 0 \le x \le s,\ z = x(s - x)\},\\
R &= \{(x, y, z) : \text{for some } s \in T,\ x = 0,\ z = 0,\ |ys - 2| \le s/2\}.
\end{aligned}$$
The set $P$ is defined by closed conditions, and $Q$ and $R$ are closed by the remark above.

For $s = 1/n$ the conditions defining $Q$ say exactly that $(x, y, z) \in C_n$, and those defining
$R$ that $(x, y, z) \in B_n$ (since $|y/n - 2| \le 1/(2n)$ means $|y - 2n| \le \frac12$); for
$s = 0$ neither can hold. So $Q = \bigcup_n C_n$ and $R = \bigcup_n B_n$. The points of $P$ with
$x = 1/n$ are those of $A_n$, and the points of $P$ with $x = 0$ are the points $(0, y, 0)$,
$y \ge 0$. Hence
$$X = (P \cup Q) \cap \bigl(\{x \ne 0\} \cup \{z \ne 0\} \cup R\bigr):$$
every point of $X$ lies in $P \cup Q$, and in the second set (points of $A_n$ have $x \ne 0$, points
of $B_n$ lie in $R$, and the only point of $C_n$ with $x = 0$ is $(0, 2n, 0) \in B_n$); conversely a
point of $P$ with $x = 0$ that lies in the second set has $z = 0$, so lies in $R \subseteq X$. The
right-hand side is the intersection of a closed set with the union of two open sets and a closed set,
so it is a $G_\delta$ set. $\blacksquare$
