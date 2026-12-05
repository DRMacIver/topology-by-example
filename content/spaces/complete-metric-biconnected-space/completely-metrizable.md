---
value: true
status: lean
lean: TopologyByExample.CompleteMetricBiconnected.isCompletelyMetrizableSpace
lean_proof: TopologyByExample.CompleteMetricBiconnected.isCompletelyMetrizableSpace required_pos_ch
---
Each piece $Y_i$ is equipped with a complete metric in which the common core $D$ embeds isometrically with pairwise distance $1$ between distinct core points, and the amalgam metric $d$ is the shortest-path metric over $D$.

Let $(x_n)_{n \in \mathbb{N}}$ be a Cauchy sequence in $(X, d)$, and let $r_n = d(x_n, D)$ be its distance to the closed core $D$. Since $x \mapsto d(x, D)$ is $1$-Lipschitz, the real sequence $(r_n)$ converges to some $r \ge 0$.

- If $r = 0$, choose $N$ such that $d(x_n, x_m) < \frac{1}{4}$ and $r_n < \frac{1}{4}$ for all $n, m \ge N$. For each $n \ge N$, pick $u_n \in D$ with $d(x_n, u_n) < \frac{1}{4}$. Then for all $n, m \ge N$,
  $$\rho(u_n, u_m) = d(u_n, u_m) \le d(u_n, x_n) + d(x_n, x_m) + d(x_m, u_m) < \frac{3}{4} < 1,$$
  so $u_n = u_N$ for every $n \ge N$. Consequently $d(x_n, u_N) = r_n \to 0$, and $(x_n)$ converges to $u_N \in D$.
- If $r > 0$, choose $N$ such that $r_n > \frac{r}{2}$ and $d(x_n, x_m) < \frac{r}{2}$ for all $n, m \ge N$. Any path between points in two distinct pieces passes through $D$ and therefore has length at least $r_n + r_m > r > d(x_n, x_m)$. Thus all $x_n$ for $n \ge N$ lie in a single piece $Y_{i_0}$, and for $n, m \ge N$ the amalgam distance coincides with the piece distance $d_{Y_{i_0}}(x_n, x_m)$. Hence $(x_n)_{n \ge N}$ is Cauchy in the complete metric space $Y_{i_0}$, so it converges in $Y_{i_0}$ and therefore in $X$.

Thus $(X, d)$ is a complete metric space, hence completely metrizable. $\blacksquare$
