---
name: 'Sequential compactness of totally countably compact strongly KC spaces under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, strongly-kc]
conclusion: sequentially-compact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.total_strongKC
lean_proof: >-
  @TopologyByExample.CompactSplitting.total_strongKC X t h2 h1 (TopologyByExample.CompactSplitting.gap_of_power a1)
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
[strongly KC](../properties/strongly-kc.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
is at least $\aleph_1$, so
$\mathfrak c<2^{\aleph_1}\le2^{\mathfrak t}$.
Pass to a subsequence lying in a compact set. The strongly KC property
is hereditary, so the [strongly KC selection theorem](strongly-kc-power-gap-selection.md)
gives a convergent subsequence there. $\blacksquare$
