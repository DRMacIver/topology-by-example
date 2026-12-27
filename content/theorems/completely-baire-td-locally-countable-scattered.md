---
name: Scatteredness of locally countable completely Baire $T_D$ spaces
kind: implication
hypotheses: [t-d, locally-countable, completely-baire]
conclusion: scattered
status: lean
lean: TopologyByExample.CompletelyBaire.scattered
---
## Statement

Every [locally countable](../properties/locally-countable.md) [completely Baire](../properties/completely-baire.md)
[$T_D$ space](../properties/t-d.md) is [scattered](../properties/scattered.md).

## Proof

Take a nonempty subset. Its closure is Baire and inherits local
countability and $T_D$. Thus the closure has
[an isolated point](td-locally-countable-baire-imply-dense-isolated-points.md).
Since the subset is dense in its closure, it contains this point,
which is isolated in the subset. $\blacksquare$
