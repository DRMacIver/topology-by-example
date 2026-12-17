---
value: true
status: lean
lean: instance
---
## Proof

Any convergent sequence in $Y$ whose limit lies in the open subspace $X$ is eventually in $X$ and therefore eventually constant because $X$ is sequentially discrete. If a sequence $(y_n)$ converges to $\infty$ with infinitely many terms $x_{n_k} \in X$, then $\nu(x_{n_k}) \to \infty$ (otherwise a bounded subsequence would stay in a closed bounded interval $[0, R]$ of finite Lebesgue measure, contradicting convergence to $\infty$). Passing to a subsequence with strictly increasing norms $\nu(x_{n_k}) \to \infty$, the set $F = \{\nu(x_{n_k}) : k \in \mathbb{N}\}$ is closed and countable, hence has Lebesgue measure $0$; its complement $Y \setminus \nu^{-1}(F)$ is an open neighbourhood of $\infty$ missing all $x_{n_k}$, a contradiction. $\blacksquare$
