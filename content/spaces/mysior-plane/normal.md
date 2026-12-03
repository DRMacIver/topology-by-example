---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_normalSpace
---
## Proof

Split the horizontal axis into the sets $A = \mathbb{Q} \times \{0\}$ and $B = (\mathbb{R} \setminus \mathbb{Q}) \times \{0\}$. Both are closed in the Mysior plane: every off-axis point is isolated, and each basic neighbourhood $U_\varepsilon(x)$ meets the horizontal axis only at $(x, 0)$.

Let $G$ be any open set in the Mysior plane containing $A$, and let $\overline{G}$ be its closure in the Mysior plane. Since $\mathbb{Q}$ is dense in $\mathbb{R}$ with the Euclidean topology, the [closure calculation on the horizontal axis](results/closures-on-the-axis.md) shows that $\{x \in \mathbb{R} : (x, 0) \in \overline{G}\}$ contains a countable intersection of dense open subsets of $\mathbb{R}$ with the Euclidean topology. The set $\mathbb{R} \setminus \mathbb{Q}$ is also a countable intersection of dense open subsets of $\mathbb{R}$ (the complements $\mathbb{R} \setminus \{q\}$ for $q \in \mathbb{Q}$). By the Baire category theorem on $\mathbb{R}$, their intersection is nonempty, so there is an irrational $x$ with $(x, 0) \in \overline{G}$. Thus $B$ meets $\overline{G}$ for every open neighbourhood $G$ of $A$, and hence $A$ and $B$ cannot be separated by disjoint open neighbourhoods. $\blacksquare$
