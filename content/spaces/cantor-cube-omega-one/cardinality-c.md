---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
---
The space $\{0, 1\}^{\omega_1}$ has cardinality $2^{\aleph_1}$. This equals $\mathfrak{c}$ if and only if [$2^{\aleph_1} = \mathfrak{c}$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
