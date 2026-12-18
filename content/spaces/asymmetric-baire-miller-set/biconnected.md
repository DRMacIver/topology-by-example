---
value: true
status: lean
lean: TopologyByExample.AsymmetricBaireMillerSet.biconnectedSpace
lean_proof: TopologyByExample.AsymmetricBaireMillerSet.biconnectedSpace required_pos_ch
---
## Proof

We show that $M$ is connected, that it meets every composant of $K$ in a countable set, that every
connected subset of $M$ with at least two points is dense in $K$, and finally that $M$ is not the
union of two disjoint connected subsets each with at least two points. Write $d$ for the Euclidean
metric.

*$M$ is connected.* Suppose that $M = H_1 \cup H_2$ with $H_1$, $H_2$ nonempty, disjoint and closed
in $M$. Then neither of $H_1$, $H_2$ meets the closure of the other, so
$U = \{w \in \mathbb{R}^2 : d(w, H_1) < d(w, H_2)\}$ and
$V = \{w \in \mathbb{R}^2 : d(w, H_2) < d(w, H_1)\}$ are disjoint open sets containing $H_1$ and
$H_2$. Choose $\rho > 0$ with $K \subseteq B(0, \rho)$, and put $U' = U \cap B(0, \rho)$ and
$V' = V \cup (\mathbb{R}^2 \setminus \overline{B(0, \rho)})$. Then
$G = \mathbb{R}^2 \setminus (U' \cup V')$ is a compact planar set disjoint from $M$, and it
separates a point $a \in H_1$ from a point $b \in H_2$ in $\mathbb{R}^2$, since $U'$ and $V'$ are
disjoint open sets containing $a$ and $b$ that cover $\mathbb{R}^2 \setminus G$. Identifying
$\mathbb{R}^2$ with $\mathbb{C}$, a compact set fails to separate $a$ from $b$ if and only if
$(z - a)/(z - b)$ has a continuous logarithm on it. Extending logarithms from components of $G$ to
neighbourhoods that are open and closed in $G$, and glueing over a finite partition of $G$ into
such sets, shows that some component $G_0$ of $G$ already separates $a$ from $b$. The set $G_0$ is
closed and connected, disjoint from $M$ and hence from $D$, and $G_0 \cap K$ separates $K$: the
component of $\mathbb{R}^2 \setminus G_0$ containing $a$ and its complement in
$\mathbb{R}^2 \setminus G_0$ are disjoint open sets, and they meet $K$ in $a$ and in $b$. So $G_0$ is
a good separator, $G_0 = B_\alpha$ for some $\alpha < \omega_1$, and $p_\alpha \in G_0 \cap M$, a
contradiction.

*$M$ meets every composant of $K$ in a countable set.* Let $\kappa$ be a composant of $K$. The set
$D \cap \kappa$ is countable. Suppose that a point $x \in P_\alpha$ and a point $y \in P_\beta$ with
$\beta < \alpha$ both lie in $\kappa$. Then $\kappa(y) = \kappa$ contains $x$, whereas the points of
$P_\alpha$ lie outside the composants of the points of $P_\beta$. So at most one stage has points
in $\kappa$, and it has countably many. Hence $M \cap \kappa$ is countable.

*Every connected subset $S \subseteq M$ with at least two points is dense in $K$, and in particular
in $M$.* The closure $\overline{S}$ of $S$ in $K$ is compact and connected. If it were a proper
subset of $K$, it would be a proper subcontinuum, so it would lie in the composant of any of its
points, and $S$ would be countable by the previous part. But a countable connected metric space has
at most one point: for $s \in S$, the image of $S$ under $d(s, \cdot)$ is a countable connected
subset of $\mathbb{R}$ containing $0$, hence equal to $\{0\}$. So $\overline{S} = K$.

*$M$ is not the union of two disjoint connected subsets each with at least two points.* Let
$\alpha < \omega_1$. The local curve $J_\alpha$ separates $K$: $K \setminus J_\alpha$ is the union
of two disjoint nonempty open subsets $U_\alpha$, $V_\alpha$ of $K$. A connected subset $S$ of $M$
that is dense in $K$ meets $U_\alpha$ and $V_\alpha$, and it cannot lie in $U_\alpha \cup V_\alpha$,
because these open sets would split it; so $S$ meets $J_\alpha$. Moreover
$J_\alpha \cap M \subseteq \delta_\alpha$: the curve $J_\alpha$ misses $D \setminus \delta_\alpha$
and the points of the stages up to $\alpha$, and the points of later stages lie outside $J_\alpha$.

Now suppose that $M = S_1 \cup S_2$ with $S_1$, $S_2$ disjoint, connected, and each with at least
two points. Both are dense in $K$, so each meets $J_\alpha \cap M \subseteq \delta_\alpha$ for every
$\alpha$. Put $D_1 = D \cap S_1$ and $D_2 = D \cap S_2$, so that
$\overline{D_1} \cup \overline{D_2} = \overline{D} = K$. Let $W$ be the set of points of $K$ with
second coordinate in $(-1, 1)$, an open subset of $K$ contained in $C \times (-1, 1)$.

- If $W \subseteq \overline{D_1}$, then $D_1$ is a good trace, witnessed by $x = 0 \in C$ and the
  window $(-1, 1) \times (-1, 1)$, since every point of $K$ in this window lies in $W$.
- Otherwise some $w = (x, y) \in W$ lies outside $\overline{D_1}$, and $x \in C$. Choose
  $\varepsilon > 0$ with $-1 \le y - \varepsilon$, $y + \varepsilon \le 1$, and such that no point
  of $K \cap ((x - \varepsilon, x + \varepsilon) \times (y - \varepsilon, y + \varepsilon))$ lies in
  $\overline{D_1}$. Every such point lies in $\overline{D_2}$, so $D_2$ is a good trace.

So $D_1$ or $D_2$ equals $\delta_\alpha$ for some $\alpha < \omega_1$, and then
$J_\alpha \cap M \subseteq \delta_\alpha$ lies inside $S_1$ or inside $S_2$. This contradicts the
fact that $J_\alpha \cap M$ meets both. $\blacksquare$
