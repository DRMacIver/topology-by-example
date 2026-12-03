---
name: The norm graph preserves the topology
status: lean
lean: TopologyByExample.ErdosNormExtension.isEmbedding_embed
---
## Statement

The map $g : E_d \to \mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ is a topological embedding.

## Proof

Each coordinate map $x \mapsto x_n$ and the norm $x \mapsto \lVert x \rVert$ are continuous in the $\ell^2$ metric on $E_d$, so $g$ is continuous. Because a sequence is determined by its coordinates, $g$ is injective. Since both $E_d$ and the subspace $g[E_d] \subseteq \mathbb{R}^{\mathbb{N}} \times \mathbb{R}$ are metrizable, continuity of the inverse $g^{-1} : g[E_d] \to E_d$ is equivalent to sequential continuity.

Suppose $(x^{(j)})_{j \in \mathbb{N}}$ is a sequence in $E_d$ and $x \in E_d$ such that $g(x^{(j)}) \to g(x)$ in $\mathbb{R}^{\mathbb{N}} \times \mathbb{R}$, meaning $x^{(j)}_n \to x_n$ for every $n \in \mathbb{N}$ and $\lVert x^{(j)} \rVert \to \lVert x \rVert$. In particular, the sequence of norms $(\lVert x^{(j)} \rVert)$ is bounded by some $M > 0$. For each $N \in \mathbb{N}$, let $v_N \in \ell^2(\mathbb{N}, \mathbb{R})$ be the truncation of $x$ to its first $N$ coordinates (matching $x_n$ for $n < N$ and $0$ for $n \ge N$). Then $\lVert x - v_N \rVert \to 0$ as $N \to \infty$, and for each fixed $N$, coordinatewise convergence yields $\langle x^{(j)} - x, v_N \rangle = \sum_{n=0}^{N-1} (x^{(j)}_n - x_n) x_n \to 0$ as $j \to \infty$.

By the triangle inequality and the Cauchy–Schwarz inequality,
$$\lvert \langle x^{(j)}, x \rangle - \lVert x \rVert^2 \rvert
\le \lvert \langle x^{(j)}, x - v_N \rangle \rvert + \lvert \langle x^{(j)} - x, v_N \rangle \rvert + \lvert \langle x, v_N - x \rangle \rvert
\le (M + \lVert x \rVert)\lVert x - v_N \rVert + \lvert \langle x^{(j)} - x, v_N \rangle \rvert.$$
Given $\varepsilon > 0$, first choose $N$ large enough that $(M + \lVert x \rVert)\lVert x - v_N \rVert < \varepsilon / 2$, and then choose $J$ so that $\lvert \langle x^{(j)} - x, v_N \rangle \rvert < \varepsilon / 2$ for all $j \ge J$. Thus $\langle x^{(j)}, x \rangle \to \lVert x \rVert^2$, and consequently
$$\lVert x^{(j)} - x \rVert^2
= \lVert x^{(j)} \rVert^2 - 2\langle x^{(j)}, x \rangle + \lVert x \rVert^2 \longrightarrow 0.$$
Hence $x^{(j)} \to x$ in $E_d$, so $g^{-1}$ is continuous and $g$ is a topological embedding. $\blacksquare$
