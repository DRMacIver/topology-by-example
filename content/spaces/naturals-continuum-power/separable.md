---
value: true
status: lean
lean: TopologyByExample.NaturalsContinuumPower.separableSpace
---
The space $C(I, \mathbb{R})$ with the compact-open topology is [separable](../../theorems/continuous-map-second-countable-separable.md); choose a countable dense subset $D \subseteq C(I, \mathbb{R})$. For each $f \in D$, define $q_f \in \mathbb{N}^I$ by $q_f(t) = \max(0, \lfloor f(t) \rfloor)$. We show that the countable set $\{q_f : f \in D\}$ is dense in $\mathbb{N}^I$.

Consider any basic cylinder prescribing $q(t_j) = n_j$ at finitely many distinct points $t_1, \dots, t_k \in I$. If $k = 0$, the cylinder is all of $\mathbb{N}^I$, which meets $\{q_f : f \in D\}$ since $D$ is nonempty. Otherwise, the assignment $t_j \mapsto n_j + 1/2$ on the closed finite set $\{t_1, \dots, t_k\} \subseteq I$ extends to a continuous function $g \in C(I, \mathbb{R})$ by the Tietze extension theorem. The set
$$
\{f \in C(I, \mathbb{R}) : n_j < f(t_j) < n_j + 1 \text{ for all } 1 \le j \le k\}
$$
is open in the compact-open topology and nonempty (containing $g$), so it contains some $f \in D$. Then $q_f(t_j) = \lfloor f(t_j) \rfloor = n_j$ for every $j$, so $q_f$ lies in the prescribed cylinder. $\blacksquare$
