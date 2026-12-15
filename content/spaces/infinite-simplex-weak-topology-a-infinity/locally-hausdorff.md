---
value: false
status: lean
lean: TopologyByExample.InfiniteSimplexWeak.not_locallyHausdorffSpace
---
Suppose $N$ is a Hausdorff neighbourhood of $z_2$, and choose an open set $U$ with $z_2 \in U \subseteq N$. Then $\Delta^1 \setminus U$ is finite. Since the open edge $\{t z_0 + (1 - t) z_1 : 0 < t < 1\} \subseteq \Delta^1$ is infinite, there is a point $y \in U \cap \Delta^1$ with $y \ne z_2$. Because $N$ is Hausdorff, there exist open sets $V_1 \ni z_2$ and $V_2 \ni y$ with $V_1 \cap V_2 \cap N = \emptyset$.

Now $V_1 \cap U$ is open and contains $z_2$, so $\Delta^1 \setminus (V_1 \cap U)$ is finite. Meanwhile $V_2 \cap U$ is weakly open and contains $y \in \Delta^1$, so $(V_2 \cap U) \cap \Delta^1$ contains a nonempty open interval of the edge $\Delta^1$, hence infinitely many points. Therefore $(V_1 \cap U) \cap (V_2 \cap U)$ is nonempty, contradicting $V_1 \cap V_2 \cap N = \emptyset$. $\blacksquare$
