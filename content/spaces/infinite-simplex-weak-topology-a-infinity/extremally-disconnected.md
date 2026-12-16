---
value: false
status: lean
lean: TopologyByExample.InfiniteSimplexWeak.not_extremallyDisconnected
---
Let $U = \{x \in \Delta^\infty : x(0) > \frac{1}{4},\; x(1) > \frac{1}{4},\; x(2) > \frac{1}{4}\}$. Then $U$ is weakly open and contains no vertex, so $U$ is open.

Every open neighbourhood $V$ of $z_3$ omits only finitely many points of $\Delta^2$, whereas $U \cap \Delta^2$ contains the infinite set $\{(\frac{1}{3} + t) z_0 + (\frac{1}{3} - t) z_1 + \frac{1}{3} z_2 : 0 < t < \frac{1}{12}\}$; hence $z_3 \in \overline{U}$. On the other hand, $W = \{x \in \Delta^\infty : x(2) < \frac{1}{4}\} \setminus Z$ (where $Z = \{z_n : n \in \mathbb{N}\}$) is weakly open, contains no vertex (so $W$ is open), and is disjoint from $U$, hence disjoint from $\overline{U}$. Since $W$ contains the infinite set $\{t z_0 + (1 - t) z_1 : 0 < t < 1\} \subseteq \Delta^2$, the set $\Delta^2 \setminus \overline{U}$ is infinite. Because $z_3 \in \overline{U}$, $\overline{U}$ is not open. $\blacksquare$
