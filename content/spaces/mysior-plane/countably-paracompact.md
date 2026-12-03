---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_countablyParacompactSpace
---
## Proof

Enumerate $\mathbb{Q}$ as $q_0, q_1, \dots$. For each $n \in \mathbb{N}$, put $A_n = \mathbb{Q} \setminus \{q_0, \dots, q_{n-1}\}$ (with $A_0 = \mathbb{Q}$) and $F_n = A_n \times \{0\}$. Every subset of the horizontal axis is closed in the Mysior plane, since off-axis points are isolated and each basic neighbourhood $U_\varepsilon(x)$ meets the horizontal axis only at $(x, 0)$. The closed sets $F_n$ decrease with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, while each $A_n$ is dense in $\mathbb{R}$ with the Euclidean topology.

Suppose for contradiction that the Mysior plane is countably paracompact. By the [decreasing closed-set characterisation of countable paracompactness](../../theorems/countably-paracompact-decreasing-closed-sets.md), there are open sets $G_n \supseteq F_n$ whose closures in the Mysior plane satisfy $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$. For each $n$, the [closure calculation on the horizontal axis](results/closures-on-the-axis.md) shows that $\{x \in \mathbb{R} : (x, 0) \in \overline{G_n}\}$ contains a countable intersection of dense open subsets of $\mathbb{R}$ with the Euclidean topology.

The intersection over all $n \in \mathbb{N}$ of these sets is again a countable intersection of dense open subsets of $\mathbb{R}$ with the Euclidean topology. By the Baire category theorem on $\mathbb{R}$, this intersection is dense and hence nonempty, yielding a point $x \in \mathbb{R}$ such that $(x, 0) \in \overline{G_n}$ for every $n$, a contradiction. $\blacksquare$
