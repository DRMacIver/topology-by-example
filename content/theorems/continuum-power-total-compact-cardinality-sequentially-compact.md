---
name: 'Sequential compactness of small totally countably compact spaces under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, cardinality-at-most-c]
conclusion: sequentially-compact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.total
lean_proof: >-
  @TopologyByExample.CompactSplitting.total X t h1 (@TopologyByExample.CompactSplitting.bound_of_gap X (TopologyByExample.CompactSplitting.gap_of_power a1) h2)
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
space $X$ with [$|X|\le\mathfrak c$](../properties/cardinality-at-most-c.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

We have $|X|\le\mathfrak c<2^{\aleph_1}\le 2^{\mathfrak t}$,
where $\mathfrak t$ is the
[tower number](../axioms/tower-number-aleph-one.md).
Apply the [cardinal criterion for total countable compactness](total-compact-carrier-criterion.md). $\blacksquare$
