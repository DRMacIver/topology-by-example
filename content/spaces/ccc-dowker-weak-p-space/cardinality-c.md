---
value: independent
cases:
  - axioms: [continuum-aleph-two]
    value: true
    status: lean
    lean: TopologyByExample.Independence.CccDowker.continuum_size
  - axioms: [~continuum-aleph-two]
    value: false
    status: lean
    lean: TopologyByExample.Independence.CccDowker.not_continuum_size
---
The [cardinality](results/sizes.md) is $\aleph_2$, so equality holds
exactly when [the continuum is $\aleph_2$](../../axioms/continuum-aleph-two.md). $\blacksquare$
