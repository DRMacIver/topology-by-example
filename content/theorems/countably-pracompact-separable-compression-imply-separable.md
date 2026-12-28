---
name: Separable compressions of countably pracompact spaces
kind: implication
hypotheses: [countably-pracompact, separable-compression]
conclusion: separable
status: lean
lean: TopologyByExample.CountablyPracompactSpace.separable
---
## Statement

A [countably pracompact](../properties/countably-pracompact.md)
space with a [separable compression](../properties/separable-compression.md)
is [separable](../properties/separable.md).

## Proof

Let $D$ be dense in $X$ with every sequence in $D$ having a cluster
point in $X$. The coarser separable metrizable topology is
[second countable](separable-metrizable-implies-second-countable.md).
Choose a countable subset $A$ of $D$ which is dense in $D$ for that
topology, by taking one point of $D$ in each basic open set that meets it.

For $x\in D$ choose a sequence in $A$ converging to $x$ in the coarser
topology. Any cluster point in the original topology is still a cluster
point in the coarser Hausdorff topology and so must equal $x$. Such a
cluster point exists by the choice of $D$. Hence the original closure
of $A$ contains $D$, so $A$ is dense in $X$. $\blacksquare$
