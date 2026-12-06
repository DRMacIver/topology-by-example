---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne
---
The clopen sets of $\beta D(\omega_1)$ correspond bijectively to $\mathcal{P}(\omega_1)$ and form a basis of cardinality $2^{\aleph_1}$; since every clopen set in a compact space is a finite union of basic open sets, the weight equals $2^{\aleph_1}$, which is at most $\mathfrak{c}$ if and only if $2^{\aleph_1} = \mathfrak{c}$. $\blacksquare$
