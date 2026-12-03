---
name: Neighbourhoods of a whole middle fibre
status: lean
lean: TopologyByExample.Solomon.exists_deleted_interval_subset_trace
---
## Statement

Let $r \in (0, 1)$, and let $U \subseteq X$ be an open set containing the entire middle fibre at $r$ (every point $p_{r, s}$ with $s \in \mathcal{F}_r$). Then there exist $l < r < b$ in $(0, 1)$ such that $(l, b) \setminus \{r\}$ is contained in the isolated trace $U \cap (0, 1)$ of $U$.

## Proof

Let $A = U \cap (0, 1)$ be the isolated trace of $U$.

*Left interval.* Suppose no interval $(l, r)$ with $l < r$ is contained in $A$. Then $(0, 1) \setminus A$ contains points arbitrarily close to $r$ from below, so we may choose a strictly increasing sequence in $(r - i_r, r)$ converging to $r$ (in the Euclidean topology) whose range lies in $(0, 1) \setminus A$. By maximality of $\mathcal{F}_r$, some $s \in \mathcal{F}_r$ meets this range infinitely often. However, $p_{r, s} \in U$ and $U$ is open in $X$, so $A$ contains all but finitely many points of $s \cup s^*$, a contradiction. Thus $(l, r) \subseteq A$ for some $l \in (0, r)$.

*Right interval.* Suppose no interval $(r, b)$ with $r < b$ is contained in $A$. Then $(0, 1) \setminus A$ contains points arbitrarily close to $r$ from above, so their reflections $2r - x$ lie in $(r - i_r, r)$ arbitrarily close to $r$ from below. Choose a strictly increasing sequence in $(r - i_r, r)$ converging to $r$ whose reflection across $r$ lies in $(0, 1) \setminus A$. By maximality of $\mathcal{F}_r$, some $s \in \mathcal{F}_r$ meets this sequence infinitely often, so $s^*$ meets $(0, 1) \setminus A$ infinitely often, again contradicting that $p_{r, s} \in U$ is open in $X$. Thus $(r, b) \subseteq A$ for some $b \in (r, 1)$.

Combining the two intervals yields $(l, b) \setminus \{r\} \subseteq A$. $\blacksquare$
