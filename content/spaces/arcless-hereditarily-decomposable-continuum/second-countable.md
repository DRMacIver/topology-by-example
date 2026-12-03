---
value: true
status: lean
lean: TopologyByExample.SineInsertionConstruction.secondCountableTopology
---
Choose a compatible metric $d$ on the [compact](compact.md) [metrizable](metrizable.md) space $M$. For each integer $n \ge 1$, the open balls of radius $1/n$ cover $M$, so by compactness finitely many of them cover $M$. The union $E$ of their centres over all $n \ge 1$ is countable and dense in $M$. The open balls $B(c, r)$ with $c \in E$ and $r \in \mathbb{Q} \cap (0, \infty)$ then form a countable base for $M$: given an open set $U \subseteq M$ and $x \in U$, choose $r \in \mathbb{Q} \cap (0, \infty)$ with $B(x, 2r) \subseteq U$ and $c \in E$ with $d(x, c) < r$, so that $x \in B(c, r) \subseteq B(x, 2r) \subseteq U$. $\blacksquare$
