---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.not_cardinality_less
  - axioms: [bounding-number-aleph-one, ~ch]
    value: true
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.cardinality_less
---
When [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md)
and the [continuum hypothesis](../../axioms/ch.md) fails, the
[cardinality $\mathfrak b$](results/derivatives.md) of the compactum is
strictly below $\mathfrak c$. The continuum hypothesis precludes this
by the [lower bound $\aleph_1\le\mathfrak b$](../../theorems/bounding-dominating-splitting-numbers.md).
$\blacksquare$
