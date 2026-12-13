---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.bellLadder_not_weaklyLocallyCompactSpace
---
## Proof

Let $y_0$ be the level-$0$ cut of the graph of $\emptyset$. Suppose $C$ were a compact neighbourhood of $y_0$ in the bounded space. Then $C$ is closed in the ambient Cantor cube, and there is a basic cylinder $W$ around $y_0$ with $W \cap X \subseteq C$. Since $X$ is dense in the compact closure $K$, we have $W \cap K \subseteq \overline{W \cap X} \subseteq C \subseteq X$. However, choosing $N$ larger than all first coordinates appearing in the finitely many coordinates defining $W$, the graph of $\{(N, 0)\}$ lies in $W \cap (K \setminus X)$, a contradiction. Hence $y_0$ has no compact neighbourhood. $\blacksquare$
