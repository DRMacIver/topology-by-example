---
name: 'Sequential compactness of totally countably compact strongly KC spaces under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, strongly-kc]
conclusion: sequentially-compact
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.total_strongKC
lean_proof: >-
  @TopologyByExample.CompactSplitting.total_strongKC X t h2 h1 (TopologyByExample.CompactSplitting.gap_of_tower a1)
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
[strongly KC](../properties/strongly-kc.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Cantor's theorem gives $\mathfrak c<2^{\mathfrak c}=2^{\mathfrak t}$.
Pass to a subsequence lying in a compact set. The strongly KC property
is hereditary, so the [strongly KC selection theorem](strongly-kc-power-gap-selection.md)
gives a convergent subsequence there. $\blacksquare$
