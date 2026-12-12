---
value: true
status: lean
lean: TopologyByExample.EverywhereDoubledLine.gdeltaDiagonal
---
Write $p$ for projection to the first coordinate and $V_q = \varphi_q(\mathbb{R})$ for the [open chart](results/locally-homeomorphic-to-the-line.md) through $q$. The map $p$ is continuous since each $p \circ \varphi_q$ is the identity on $\mathbb{R}$. We have
$$
\Delta_X = \left(\bigcup_{q \in X} V_q \times V_q\right)
\cap \bigcap_{n \ge 1} \{(x,y) : |p(x) - p(y)| < 1/n\}.
$$
Indeed, the inequalities force equality of first coordinates, and $p$ is injective on each $V_q$. Conversely each point lies in its own chart. The union and each set defined by an inequality are open. $\blacksquare$
