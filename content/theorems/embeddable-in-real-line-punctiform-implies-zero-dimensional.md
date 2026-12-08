---
name: Punctiform spaces embeddable in the real line are zero-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
- punctiform
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_punctiform_zeroDimensional
---
## Statement

Every [punctiform](../properties/punctiform.md) space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

For an embedding $f : X \to \mathbb{R}$, punctiformity implies that $f(X)$ contains no nondegenerate closed interval, so $\mathbb{R} \setminus f(X)$ is dense in $\mathbb{R}$. Preimages of open intervals with endpoints in $\mathbb{R} \setminus f(X)$ therefore form a clopen basis for $X$. $\blacksquare$
