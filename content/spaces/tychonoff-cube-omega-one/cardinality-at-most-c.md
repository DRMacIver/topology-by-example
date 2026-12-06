---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
---
The cardinality of $[0, 1]^{\omega_1}$ is $\mathfrak{c}^{\aleph_1} = 2^{\aleph_1}$, which is at most $\mathfrak{c}$ if and only if $2^{\aleph_1} = \mathfrak{c}$. $\blacksquare$
