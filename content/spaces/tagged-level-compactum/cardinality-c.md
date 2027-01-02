---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.cardinality_continuum
  - axioms: [bounding-number-aleph-one, ~ch]
    value: false
    status: lean
    lean: TopologyByExample.TaggedLevels.Compactum.not_cardinality_continuum
---
The compactum [has size $\mathfrak b$](results/derivatives.md).
Under the [continuum hypothesis](../../axioms/ch.md),
the [bounds](../../theorems/bounding-dominating-splitting-numbers.md)
$\aleph_1\le\mathfrak b\le\mathfrak c$ give equality throughout.
When [$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md)
and the continuum hypothesis fails, $\mathfrak b<\mathfrak c$. $\blacksquare$
