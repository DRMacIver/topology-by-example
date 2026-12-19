---
value: false
status: lean
lean: TopologyByExample.LiphamCone.SorgenfreyPlaneCone.not_hasDispersionPoint
---
## Proof

Let $z \in Z$. We find a connected subset of $Z \setminus \{z\}$ with more than
one point.

The space $Y = M \setminus \{p\}$ is connected, and every connected subset of
$Y$ with at least two points
[is dense](../cantor-tree-biconnected-set/biconnected.md). Let $E$ be $Y$ with
the point $\pi(z)$ removed if it lies in $Y$. If $\pi(z) = p$, then $E = Y$ is
connected. Otherwise, suppose that $E$ is the union of
disjoint nonempty relatively open sets $U$ and $V$. Then
$U \cup \{\pi(z)\}$ is connected, has at least two points and misses the
nonempty open subset $V$ of $Y$, which is impossible. Hence $E$ is connected.

The copy of $E$ in $\Gamma$ is therefore an infinite connected subset of
$Z \setminus \{z\}$. $\blacksquare$
