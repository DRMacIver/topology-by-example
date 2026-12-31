---
value: independent
cases:
  - axioms: [continuum-above-aleph-two]
    value: true
    status: lean
    lean: TopologyByExample.Independence.CccDowker.below_continuum
  - axioms: [~continuum-above-aleph-two]
    value: false
    status: lean
    lean: TopologyByExample.Independence.CccDowker.not_below_continuum
---
The [cardinality](results/sizes.md) is $\aleph_2$, so the comparison
holds exactly when [the continuum exceeds $\aleph_2$](../../axioms/continuum-above-aleph-two.md). $\blacksquare$
