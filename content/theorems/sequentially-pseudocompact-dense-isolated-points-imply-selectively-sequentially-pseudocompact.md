---
name: Convergent selections from dense isolated points
kind: implication
hypotheses: [sequentially-pseudocompact, dense-isolated-points]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.selectivelySequentially
---
## Statement

Every [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
space with [dense isolated points](../properties/dense-isolated-points.md) is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, choose an isolated point $x_n\in U_n$
for each $n$. Apply sequential pseudocompactness to the open sets
$\{x_n\}$. This gives a point $x$ and strictly increasing indices $n_k$
such that every neighbourhood of $x$ meets $\{x_{n_k}\}$ for all
sufficiently large $k$. Thus $x_{n_k}\to x$. $\blacksquare$
