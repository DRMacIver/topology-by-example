---
value: false
status: lean
lean: TopologyByExample.InfiniteSimplexWeak.not_compactSpace
---
Let $Z = \{z_m : m \in \mathbb{N}\}$. For each $n \in \mathbb{N}$, define
$$U_n = \left\{x \in \Delta^\infty : \sum_{i=0}^n x(i) > \frac{1}{2}\right\} \setminus (Z \setminus \{z_n\}).$$
Each $U_n$ is weakly open (finite sums of coordinates are weakly continuous, and $Z \setminus \{z_n\}$ is weakly closed). The only vertex in $U_n$ is $z_n$, and if $n = m + 1$ then every $x \in \Delta^m$ satisfies $\sum_{i=0}^{m+1} x(i) = 1 > \frac{1}{2}$, so $\Delta^m \setminus U_{m+1} \subseteq \Delta^m \cap Z$ is finite. Thus each $U_n$ is open.

Every $x \in \Delta^\infty$ belongs to $U_n$ where $n = \max \operatorname{supp}(x)$, so $\{U_n : n \in \mathbb{N}\}$ is an open cover of $\Delta^\infty$. Any finite subfamily $\{U_n : n \in F\}$ misses $z_M$ for $M = \max F + 1$ (since $\sum_{i=0}^n z_M(i) = 0$ for all $n < M$), so there is no finite subcover. $\blacksquare$
