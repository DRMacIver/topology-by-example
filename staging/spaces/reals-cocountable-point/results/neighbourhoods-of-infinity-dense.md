---
name: Every neighbourhood of $\infty$ is dense
status: lean
lean: TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
order: 1
---
## Statement

Every neighbourhood of $\infty$ is dense in $X$.

## Proof

Let $N$ be a neighbourhood of $\infty$; it contains an open set $U \cup \{\infty\}$ with $U$
Euclidean open and $\mathbb{R} \setminus U$ countable. Let $W$ be a nonempty open set. If
$\infty \in W$, then $W$ meets $N$ at $\infty$. Otherwise $W$ is a nonempty Euclidean open subset of
$\mathbb{R}$, so it is uncountable and is not contained in the countable set $\mathbb{R} \setminus U$;
a point of $W \cap U$ lies in $W \cap N$. $\blacksquare$
