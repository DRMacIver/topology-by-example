---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
---
The Stone–Čech compactification $\beta D(\omega_1)$ has cardinality $2^{2^{\aleph_1}}$. Under [$2^{\aleph_1} = \mathfrak{c}$](../../axioms/continuum-power-aleph-one.md) this equals $2^{\mathfrak{c}}$; under [the continuum hypothesis](../../axioms/ch.md) it equals $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$. $\blacksquare$
