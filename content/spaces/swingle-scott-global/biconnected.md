---
value: true
status: lean
lean: TopologyByExample.SwingleScottGlobal.biconnectedSpace
---
## Proof

The graph and its original topology are those of the [radial construction](../swingle-power-global/index.md). Its projection fibres are singletons and $D$, which is totally disconnected. The punctured Swingle space is connected, and the graph is dense. Thus the original space is connected. A connected subset with at least two points has a nondegenerate projection, dense in the widely connected Swingle space, so the subset is dense on the graph and hence in $Y$.

The [closure and filter argument](../swingle-power-global/biconnected.md) applies here: every refined neighbourhood contains a basic neighbourhood $O\cap H$ of its centre, taking $H=Y$ wherever the original neighbourhoods are retained. The closure of that basic neighbourhood contains its original open support $O$. A refined clopen set and its complement are therefore originally open, giving connectedness. Any connected set $A$ with at least two points is originally dense, and must belong to $\mathcal F$, since otherwise some $H\in\mathcal F$ misses $A$ on an originally open patch of the graph. Adjoining a single point of $A$ to $H$ would isolate it in $A$. Two such connected sets must meet. They are also dense in the refinement, since their intersections with each filter member are originally dense. $\blacksquare$
