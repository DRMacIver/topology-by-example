---
name: First countable Scott dcpos with a compact open basis are convergently strongly Choquet
kind: implication
hypotheses: [first-countable, compact-open-basis, scott, d-space]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_compactOpenBasis
---
## Statement

Every [first countable](../properties/first-countable.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) and a
[basis of compact open sets](../properties/compact-open-basis.md)
is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

For $x$ in an open set $U$, choose a compact open $K$ with
$x\in K\subseteq U$. Such a $K$ is the
[upward closure of a finite subset](compact-open-basis-scott-d-space-implies-sober.md)
in the specialisation order. The
[finite approximation criterion](convergent-choquet-finite-approximation.md)
therefore applies. $\blacksquare$

In fact, [countable neighbourhood bases at the locally closed points suffice](compact-open-basis-scott-d-space-convergent-choquet-criterion.md).
