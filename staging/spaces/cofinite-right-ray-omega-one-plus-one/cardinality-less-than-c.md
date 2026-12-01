---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.not_less_of_ch
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.less_of_not_ch
---
The space has [cardinality $\aleph_1$](results/cardinality.md). This equals $\mathfrak c$ under [CH](../../axioms/ch.md) and is smaller than $\mathfrak c$ when CH fails. $\blacksquare$
