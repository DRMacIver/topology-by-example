---
name: The norm graph preserves the topology
status: lean
lean: TopologyByExample.ErdosNormExtension.isEmbedding_embed
---
## Statement

The map $g:E_d\to\mathbb R^{\mathbb N}\times\mathbb R$ is a topological embedding.

## Proof

Each coordinate and the norm are continuous in the Hilbert metric, so $g$ is
continuous. The coordinates make it injective. To check continuity of its
inverse, suppose $x^{(j)}_n\to x_n$ for every $n$ and
$\lVert x^{(j)}\rVert\to\lVert x\rVert$.

Let $v_N$ be the truncation of $x$ to its first $N$ coordinates. Then
$v_N\to x$ in Hilbert norm. The norms of $x^{(j)}$ are eventually bounded
by some $M$. For fixed $N$, coordinate convergence gives
$\langle x^{(j)},v_N\rangle\to\langle x,v_N\rangle$.
Cauchy–Schwarz bounds the error from replacing $x$ by $v_N$ by
$M\lVert x-v_N\rVert$ for the first inner product and
$\lVert x\rVert\lVert x-v_N\rVert$ for the second. First choose $N$ large
and then let $j$ tend to infinity. This proves
$\langle x^{(j)},x\rangle\to\lVert x\rVert^2$. Consequently
$$\lVert x^{(j)}-x\rVert^2
 =\lVert x^{(j)}\rVert^2-2\langle x^{(j)},x\rangle+\lVert x\rVert^2\longrightarrow0.$$
The inverse is sequentially continuous between metrizable spaces, hence
continuous. $\blacksquare$
