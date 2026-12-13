---
value: true
status: lean
lean: TopologyByExample.SwingleMillerMainClosures.SwinglePowerGlobal.anticompactSpace
---
Let $K \subseteq Y$ be compact in the global refined topology. Since the identity map to the original Hausdorff topology is continuous, $K$ is originally closed. Suppose for contradiction that the original interior $U$ of $K$ is nonempty. Then $K \setminus (U \cap T_1)$ is compact in the refined topology, hence originally closed, so $U \cap T_1 = U \setminus (K \setminus (U \cap T_1))$ is originally open and nonempty (as $T_1$ is originally dense). This contradicts the original density of $Y \setminus T_1$. Thus $K$ is originally nowhere dense. For any $x \in K$, the complement of $K \setminus \{x\}$ contains the dense originally open set $Y \setminus K$, so its intersection with every member of $\mathcal{F}$ is originally dense; by maximality of $\mathcal{F}$, it belongs to $\mathcal{F}$ and is therefore a refined-open neighbourhood of $x$ meeting $K$ only at $x$. Hence $K$ is discrete as well as compact, and therefore finite. $\blacksquare$
