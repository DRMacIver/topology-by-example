---
name: 'Total countable compactness at $\aleph_1$'
kind: implication
hypotheses: [totally-countably-compact, cardinality-aleph-one]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactSplitting.total_aleph
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
space of [size $\aleph_1$](../properties/cardinality-aleph-one.md)
is [sequentially compact](../properties/sequentially-compact.md).

## Proof

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
is at least $\aleph_1$, so Cantor's theorem gives
$\aleph_1<2^{\aleph_1}\le 2^{\mathfrak t}$. Apply the
[cardinal criterion for total countable compactness](total-compact-carrier-criterion.md).
$\blacksquare$
