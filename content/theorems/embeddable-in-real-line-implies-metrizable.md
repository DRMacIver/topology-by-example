---
name: Subspaces of the real line are metrizable
kind: implication
hypotheses: [embeddable-in-real-line]
conclusion: metrizable
status: lean
lean: TopologyByExample.embeddableInRealLine_metrizable
---
## Statement

Every space [embeddable in the real line](../properties/embeddable-in-real-line.md) is [metrizable](../properties/metrizable.md).

## Proof

For an embedding $f : X \to \mathbb{R}$, the metric $d(x,y) = |f(x)-f(y)|$ induces the given topology on $X$. $\blacksquare$
