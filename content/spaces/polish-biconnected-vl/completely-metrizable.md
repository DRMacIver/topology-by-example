---
value: true
status: lean
lean: TopologyByExample.PolishBiconnectedVL.Space.isCompletelyMetrizableSpace
lean_proof: TopologyByExample.PolishBiconnectedVL.Space.isCompletelyMetrizableSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
---
We verify that the quotient metric $d_X$ on $X = (Y \setminus A) \sqcup D_X$ is complete. Let $(x_n)_{n \in \mathbb{N}}$ be a Cauchy sequence in $(X, d_X)$.

- If for every $\varepsilon > 0$ there is $N$ such that every $x_n$ ($n \ge N$) lies within distance $\varepsilon$ of some mark $p_d \in D_X$, choose $N_0$ so that $d_X(x_n, x_m) < \frac{1}{4}$ for all $n, m \ge N_0$ and $d_X(x_{N_0}, p_{d_0}) < \frac{1}{4}$ for some $d_0 \in \mathbb{N}$. Because distinct marks in $D_X$ lie at distance $1$, any mark $p_d$ with $d_X(x_n, p_d) < \frac{1}{4}$ ($n \ge N_0$) satisfies $d_X(p_d, p_{d_0}) < \frac{3}{4} < 1$, hence $d = d_0$. Thus $x_n \to p_{d_0}$.
- Otherwise, there exists $\varepsilon_0 > 0$ such that infinitely many terms lie at distance at least $\varepsilon_0$ from every mark in $D_X$. By the Cauchy condition, a tail $(x_n)_{n \ge N_1}$ stays at distance strictly greater than $\varepsilon_0 / 2$ from $D_X$, so every $x_n$ ($n \ge N_1$) lies in $Y \setminus A$. Whenever $d_X(x_m, x_n) < \min(\varepsilon_0 / 2, 1 / 2)$, the chain metric agrees with $\delta(x_m, x_n) < 1$, which bounds the complete base metric $\delta_0(x_m, x_n)$. Hence $(x_n)_{n \ge N_1}$ is $\delta_0$-Cauchy in the complete metric space $Y$, converges to some $y \in Y$, and therefore $x_n = Q(x_n) \to Q(y)$ in $X$ by continuity of the quotient map $Q : Y \to X$.

Thus $(X, d_X)$ is a complete metric space, hence completely metrizable. $\blacksquare$
