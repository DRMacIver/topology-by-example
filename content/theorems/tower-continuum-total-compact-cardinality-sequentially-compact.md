---
name: 'Sequential compactness of small totally countably compact spaces under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, cardinality-less-than-2-to-c]
conclusion: sequentially-compact
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.total
lean_proof: >-
  @TopologyByExample.CompactSplitting.total X t h1 (@TopologyByExample.CompactSplitting.bound_of_tower X a1 h2)
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
space $X$ with [$|X|<2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

We have $|X|<2^{\mathfrak c}=2^{\mathfrak t}$.
Apply the [cardinal criterion for total countable compactness](total-compact-carrier-criterion.md). $\blacksquare$
