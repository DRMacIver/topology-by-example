---
value: independent
cases:
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.Independence.CccDowker.at_most_c
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.Independence.CccDowker.not_at_most_c
---
The [cardinality](results/sizes.md) is $\aleph_2$, so it exceeds
$\mathfrak c$ under the [continuum hypothesis](../../axioms/ch.md).
Otherwise $\mathfrak c>\aleph_1$ and hence $\mathfrak c\ge\aleph_2$. $\blacksquare$
