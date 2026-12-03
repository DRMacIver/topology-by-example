---
name: Embeddings from small-fibre approximations
kind: general
status: lean
lean: TopologyByExample.SmallFiberEmbeddings.exists_embedding
---
## Statement

Let $X$ be a compact metric space, let $Y$ be a complete metric space,
and let $\mathcal{F}$ be a nonempty family of continuous maps $X \to Y$.
Suppose that for every $f \in \mathcal{F}$ and all $\varepsilon, \eta > 0$, there
is $g \in \mathcal{F}$ such that
$$\sup_{x \in X} d(f(x), g(x)) < \varepsilon$$
and any two points in the same fibre of $g$ are at distance less than $\eta$.
Then $X$ has a closed topological embedding into $Y$.

## Proof

If $X$ is empty, the unique map $X \to Y$ is vacuously a closed topological embedding; assume $X$ is nonempty.
By the theorem that [compact small fibres give uniform control](compact-small-fibers-uniform-control.md), any continuous map $g : X \to Y$ whose fibres have diameter strictly less than $\eta$ admits $r > 0$ such that $d(x, y) \ge \eta$ implies $d(g(x), g(y)) > 2r$.

We construct recursively a sequence $(u_n)_{n \in \mathbb{N}}$ in $\mathcal{F}$ and positive numbers $(r_n)_{n \in \mathbb{N}}$ such that for each $n$,
$$d(x, y) \ge \frac{1}{n + 1} \Longrightarrow d(u_n(x), u_n(y)) > 2r_n,$$
and
$$\sup_{x \in X} d(u_n(x), u_{n+1}(x)) < \min_{0 \le i \le n} \frac{r_i}{2 \cdot 2^n}.$$
For $n = 0$, start from any member of $\mathcal{F}$ and apply the approximation hypothesis with $\varepsilon = 1$ and $\eta = 1$ to obtain $u_0 \in \mathcal{F}$ with fibre diameter less than $1$, and choose $r_0 > 0$ as above.
Given $u_0, \dots, u_n$ and $r_0, \dots, r_n$, the minimum $\varepsilon_n = \min_{0 \le i \le n} r_i / (2 \cdot 2^n)$ is strictly positive, so the approximation hypothesis applied to $u_n$ with $\varepsilon_n$ and $\eta = 1/(n + 2)$ supplies $u_{n+1} \in \mathcal{F}$, and uniform control supplies $r_{n+1} > 0$.

For every $i \le n$, we have $\sup_{x \in X} d(u_n(x), u_{n+1}(x)) \le r_i / (2 \cdot 2^n)$.
Taking $i = 0$ shows that $(u_n)$ is uniformly Cauchy.
Since $Y$ is complete, $(u_n)$ converges uniformly to a continuous map $u : X \to Y$.
For each fixed $i$ and every $m \ge i$, the triangle inequality gives
$$\sup_{x \in X} d(u_i(x), u_m(x)) \le \sum_{n=i}^{m-1} \frac{r_i}{2 \cdot 2^n} < \frac{r_i}{2} \sum_{n=0}^{\infty} 2^{-n} = r_i,$$
and letting $m \to \infty$ yields $\sup_{x \in X} d(u_i(x), u(x)) \le r_i$.

To see that $u$ is injective, let $x, y \in X$ be distinct and choose $i \in \mathbb{N}$ with $1/(i + 1) \le d(x, y)$.
If $u(x) = u(y)$, the triangle inequality would give
$$d(u_i(x), u_i(y)) \le d(u_i(x), u(x)) + d(u(y), u_i(y)) \le r_i + r_i = 2r_i,$$
contradicting $d(u_i(x), u_i(y)) > 2r_i$.
Hence $u$ is a continuous injection from the compact space $X$ into the Hausdorff metric space $Y$, and is therefore a closed map and a closed topological embedding. $\blacksquare$
