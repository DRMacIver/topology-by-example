---
value: independent
cases:
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
---
The Cantor cube $\{0, 1\}^{\omega_1}$ is sequentially compact if and only if $\mathfrak{s} > \aleph_1$: a splitting family of size $\aleph_1$ encodes a sequence with no convergent subsequence, while conversely any sequence without a convergent subsequence yields a splitting family of size at most $\aleph_1$. $\blacksquare$
