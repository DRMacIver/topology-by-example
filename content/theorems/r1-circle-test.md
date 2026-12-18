---
name: "Testing first homology by embedded circles in a preregular space"
kind: general
concerns: {properties: [r1, dim-at-most-one, trivial-first-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_trivial_iff
---
## Statement

In a [preregular](../properties/r1.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md),
[first integral homology vanishes](../properties/trivial-first-homology.md)
if and only if no [circle](../spaces/circle/index.md) embeds in $X$.

## Proof

Let $q:X\to Q$ identify indistinguishable points. The quotient is
[Hausdorff](kolmogorov-quotient-r1.md) and has dimension at most one
since a [continuous section](kolmogorov-quotient-homotopy-equivalence.md)
makes it a [retract](retract-covering-dimension.md). The same section
lifts any embedded circle in $Q$ to an embedded circle in $X$.

Conversely, the points of an embedded circle in $X$ are pairwise
distinguishable by open sets of $X$. Thus $q$ restricts to an
injection of this circle into $Q$, necessarily an embedding by compactness.
Now apply the [circle test](weak-hausdorff-circle-test.md) to $Q$.
The projection induces an isomorphism on first homology because it is
a homotopy equivalence. $\blacksquare$
