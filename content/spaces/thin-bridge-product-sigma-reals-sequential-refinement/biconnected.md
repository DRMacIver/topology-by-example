---
value: true
status: lean
lean: TopologyByExample.LiphamThin.ThinRefinement.biconnectedSpace
---
## Proof

We show that a set $A\subseteq Z$ with at least two points is connected in $X$ if and only if it is connected in $Z$. One direction holds because the topology of $X$ is finer.

Let $A$ be connected in $Z$ and suppose that $A=G\sqcup H$ with $G,H$ nonempty and open in $A$ for the topology of $X$. If $p\notin A$, the two topologies agree on $A$, which is impossible; so let $p\in G$. There is an open neighbourhood $V$ of $p$ in $Z$ with $(V\setminus S)\cap A\subseteq G$. Suppose that $x\in V\cap H$. Then $x\in S$, and since the only limit point of $S$ in the Hausdorff space $Z$ is $p$, there is a neighbourhood $W\subseteq V$ of $x$ in $Z$ with $W\cap S=\{x\}$ and $W\cap A\subseteq H$. The points of $W\cap A$ other than $x$ lie in $(V\setminus S)\cap A\subseteq G$, so there are none: $x$ is isolated in $A$, contrary to the connectedness of $A$. Hence $V\cap A\subseteq G$, and $G,H$ are open in $A$ for the topology of $Z$ too, a contradiction.

So $X$ and $Z$ have the same connected subsets. Since $\Sigma$ is totally disconnected, $Z$ is [biconnected](../../theorems/thin-bridge-product-dispersion.md), and hence so is $X$. $\blacksquare$
