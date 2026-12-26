---
name: 'Well-based punctiform pseudocompact topological groups have cardinality at most $2^{\mathfrak{c}}$'
kind: implication
hypotheses:
  - admits-topological-group-structure
  - well-based
  - punctiform
  - pseudocompact
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.card_le_two_pow_continuum_of_topGroup_wellBased_punctiform_pseudocompact
---
## Statement

Every [well-based](../properties/well-based.md), [punctiform](../properties/punctiform.md), [pseudocompact](../properties/pseudocompact.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $X$ be such a space. Since $X$ is punctiform, it is [totally path disconnected](punctiform-implies-totally-path-disconnected.md), hence [T₁](totally-path-disconnected-implies-t1.md) and therefore [T₀](t1-implies-t0.md). Moreover, $X$ is [second countable](admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-second-countable.md). Every [second countable T₀ space has cardinality at most $2^{\mathfrak{c}}$](second-countable-t0-implies-cardinality-at-most-2-to-c.md). $\blacksquare$
