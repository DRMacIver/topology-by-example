---
name: Finite T₀ spaces have finite Cantor-Bendixson rank
kind: implication
hypotheses: [finite, t0]
conclusion: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) space has
[finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md).

## Proof

Every finite T₀ space is [scattered](../properties/scattered.md), so every nonempty
subset $S \subseteq X$ contains a point isolated in $S$, and hence $S'$ is a strict
subset of $S$. By induction on $n$, while $X^{(n)}$ is nonempty its cardinality
strictly decreases at each step: $|X^{(n+1)}| < |X^{(n)}|$. Since $X$ is finite,
$X^{(|X|)} = \varnothing$. $\blacksquare$
