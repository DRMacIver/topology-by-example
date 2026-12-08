---
name: Spaces embeddable in the real line are countable-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional
---
## Statement

Every space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

For an embedding $f : X \to \mathbb{R}$, both $f^{-1}(\mathbb{Q})$ and $f^{-1}(\mathbb{R} \setminus \mathbb{Q})$ are zero-dimensional subspaces whose union is $X$. $\blacksquare$
