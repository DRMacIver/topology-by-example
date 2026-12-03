---
value: false
status: lean
lean: TopologyByExample.RoyLattice.not_semiregular_point
---
Choose a point $p = (r, 2)$ on line $2$ and a basic neighbourhood $O$ of $p$, which lies entirely on line $2$. Suppose $U$ is any open neighbourhood of $p$ contained in $O$. Then $U$ contains a basic neighbourhood of $p$ on line $2$ determined by some open interval $J = (a, b)$ with $r \in J$.

Every point $(s, 1)$ on line $1$ with $s \in J$ belongs to $\overline{U}$: any basic neighbourhood of $(s, 1)$ meets line $2$ in a nonempty subinterval of $J$, which contains points of $(C_2 \times \{2\}) \cap U$ because $C_2$ is dense in $\mathbb{Q}$. Let $W$ be the set of all points on lines $1$ and $2$ with horizontal coordinate in $J$. Then $W$ is open (being the union of the basic neighbourhoods on lines $1$ and $2$ determined by $J$) and $W \subseteq \overline{U}$, so $W \subseteq \operatorname{int} \overline{U}$. Since $C_1$ is dense in $\mathbb{Q}$, the set $W$ contains points on line $1$, which lie outside $O$ and hence outside $U$. Therefore $U \ne \operatorname{int} \overline{U}$, so no open neighbourhood of $p$ contained in $O$ is regular open, and the space is not [semiregular](../../properties/semiregular.md). $\blacksquare$
