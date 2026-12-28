---
value: independent
cases:
  - axioms: [bounding-number-aleph-one, ~ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinHurewicz.small
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinHurewicz.not_small
---
If $\mathfrak b=\aleph_1<\mathfrak c$, then $|A|=\aleph_1<\mathfrak c$.
Under [CH](../../axioms/ch.md) every uncountable set of reals has
size $\mathfrak c$. $\blacksquare$
