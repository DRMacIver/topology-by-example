---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
---
## Proof

Consider the disjoint closed subsets $A = \mathbb{Z} + \tfrac{1}{2}$ and $B = \mathbb{Z}$ of the normal space $\mathbb{R}$. Since [disjoint closed sets in a normal space have disjoint closures in the Stone–Čech compactification](../../theorems/disjoint-stone-cech-hulls.md), the closures $\overline{A}^{\,\beta\mathbb{R}}$ and $\overline{B}^{\,\beta\mathbb{R}}$ in $\beta\mathbb{R}$ are disjoint. Because $A$ is closed and unbounded in $\mathbb{R}$, $\overline{A}^{\,\beta\mathbb{R}}$ contains a point $p \in \beta\mathbb{R} \setminus \mathbb{R}$ (otherwise $\overline{A}^{\,\beta\mathbb{R}} = A$ would be compact in $\mathbb{R}$). Moreover, $A$ is disjoint from $\mathbb{N}$, so $\overline{A}^{\,\beta\mathbb{R}}$ is disjoint from $H$ and hence lies in $\Lambda$; in particular $p \in \Lambda$. Then $W = \Lambda \setminus \overline{B}^{\,\beta\mathbb{R}}$ is an open neighbourhood of $p$ in $\Lambda$.

Suppose $V \subseteq W$ is a connected open neighbourhood of $p$ in $\Lambda$. Since $\mathbb{R}$ is dense in $\Lambda$, $V$ meets $\mathbb{R}$ at some point $x$. Because $V \subseteq W$ is disjoint from $\mathbb{Z}$, there is an integer $k \in \mathbb{Z}$ with $k < x < k + 1$. Since $\mathbb{R}$ is open in $\Lambda$, the open interval $(k, k + 1)$ is open in $\Lambda$, so $U = V \cap (k, k + 1)$ is open in $V$. Since $[k, k + 1]$ is compact and $\Lambda$ is Hausdorff, $[k, k + 1]$ is closed in $\Lambda$, so $U' = V \setminus [k, k + 1]$ is also open in $V$. Because $k, k + 1 \notin V$, we have $V = U \cup U'$ with $U \cap U' = \emptyset$. Both $U$ and $U'$ are nonempty ($x \in U$ and $p \in U'$), contradicting the connectedness of $V$. $\blacksquare$
