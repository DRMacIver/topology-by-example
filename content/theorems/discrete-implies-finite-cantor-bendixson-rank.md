---
name: Discrete spaces have finite Cantor-Bendixson rank
kind: implication
hypotheses: [discrete]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology
---
## Statement

Every [discrete](../properties/discrete.md) space has
[finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

In a discrete space $X$, every singleton $\{x\}$ is open, so every point of $X$ is
isolated. Hence the first Cantor-Bendixson derivative $X^{(1)}$ is empty.
$\blacksquare$
