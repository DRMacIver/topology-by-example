---
name: Compact neighbourhood closures under no nontrivial convergent sequences and core compactness
kind: implication
hypotheses: [countably-metacompact, pseudonormal, core-compact, ~has-nontrivial-convergent-sequence]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_dim_sequence
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md),
[pseudonormal](../properties/pseudonormal.md) and
[core-compact](../properties/core-compact.md).
Suppose $X$ has
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point closure contains a
[closed class of indistinguishable points](countably-metacompact-closed-classes.md).
An infinite class would contain an injective sequence. It would
converge to every point of that class, since every neighbourhood
of any of its points contains the whole class.
Thus each of these classes is at most countable. The
[shrinking argument for core-compact spaces](countable-closed-classes-pseudonormal-core-compact.md)
now gives an open neighbourhood with compact closure at every point. $\blacksquare$
