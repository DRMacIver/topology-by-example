---
value: false
status: lean
lean: TopologyByExample.rigidTreeLayer_prod_self_not_extremallyDisconnected
---
Let $q$ be a non-isolated point of the rigid tree layer $X$. Because $X$ is countable, Hausdorff, and zero-dimensional, $X \setminus \{q\}$ can be partitioned into pairwise disjoint clopen sets $\{D_n : n \in \mathbb{N}\}$. The open union $W = \bigcup_{n \in \mathbb{N}} (D_n \times D_n)$ has $(q, q)$ in its closure (every basic neighbourhood $U \times V$ of $(q, q)$ meets $X \setminus \{q\}$ in $U \cap V$), yet no product neighbourhood $U \times V$ of $(q, q)$ lies in $\overline{W}$: picking $x \in U \cap D_n$ and $y \in (V \setminus D_n) \cap D_m$ with $m \neq n$ gives an open rectangle $D_n \times D_m$ around $(x, y)$ disjoint from $W$. Hence $\overline{W}$ is not open. $\blacksquare$
