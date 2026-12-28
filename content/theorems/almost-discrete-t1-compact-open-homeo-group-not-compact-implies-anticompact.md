---
name: 'A compactness dichotomy for almost discrete T₁ spaces'
kind: implication
hypotheses: [almost-discrete, t1, compact-open-homeo-group, ~compact]
conclusion: anticompact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.anticompact_of_compactOpen
---
## Statement

Let $X$ be a noncompact [almost discrete](../properties/almost-discrete.md)
[$T_1$](../properties/t1.md) space with a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).
Then $X$ is [anticompact](../properties/anticompact.md).

## Proof

Let $p$ be the nonisolated point. By the $T_1$ property the intersection
of its neighbourhoods is $\{p\}$. Since $X$ is not
[compact](../properties/compact.md), the
[general criterion](almost-discrete-compact-open-characterization.md)
shows that $K\setminus\{p\}$ is finite for every compact $K\subseteq X$.
Hence every compact set is finite. $\blacksquare$

Conversely, [compact](almost-discrete-compact-implies-compact-open-homeo-group.md)
almost discrete spaces and
[anticompact scattered](scattered-anticompact-implies-compact-open-homeo-group.md)
spaces have this property.
