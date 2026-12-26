---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.SignLimitTracks.cardinalityAtMostContinuum
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.SignLimitTracks.not_cardinalityAtMostContinuum
---
The [cardinality](results/cardinality.md) is $2^{\aleph_1}$, which is
at least $2^{\aleph_0}=\mathfrak c$. Thus the space has at most
continuum many points precisely when
[$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md).
$\blacksquare$
