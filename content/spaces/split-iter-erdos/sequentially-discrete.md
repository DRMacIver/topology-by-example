---
value: true
status: lean
lean: instance
---
## Proof

Suppose $(x_n)_{n \in \mathbb{N}}$ converges to $x$ in $X$ with infinitely many terms distinct from $x$. If the projections $f(\pi(x_n))$ took infinitely many values in $\mathbb{Q}^{\mathbb{N}}$, a subsequence would converge to $f(\pi(x))$ through pairwise disjoint basic clopen sets $(U_k)$, and an alternating recipe $(U_k, 2\mathbb{N})$ at some stage $\alpha < \omega_1$ would force the coordinate $z(\alpha, t)$ to oscillate along the sequence, contradicting convergence. Thus $f(\pi(x_n))$ is eventually constant, and since $f$ is injective, $\pi(x_n)$ is eventually constant. Passing to a countable ordinal $\alpha$ above all coordinates separating the finitely many distinct points of the sequence would similarly split any remaining oscillation, so $x_n = x$ eventually. $\blacksquare$
