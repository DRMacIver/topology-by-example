---
name: 'Convergent selections give sequential pseudocompactness'
kind: implication
hypotheses: [selectively-sequentially-pseudocompact]
conclusion: sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.sequentiallyPseudocompact
---
## Statement

Every [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
space is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, choose $x_n\in U_n$ with
$x_{n_k}\to x$. Every neighbourhood of $x$ contains $x_{n_k}$ and thus
meets $U_{n_k}$ for all sufficiently large $k$. $\blacksquare$
