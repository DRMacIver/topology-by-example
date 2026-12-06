---
value: independent
cases:
  - axioms: [~splitting-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
  - axioms: [splitting-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
---
Since $\{0, 1\}^{\omega_1}$ embeds as a closed subspace of $[0, 1]^{\omega_1}$ and surjects continuously onto $[0, 1]^{\omega_1}$, sequential compactness of $[0, 1]^{\omega_1}$ is equivalent to sequential compactness of $\{0, 1\}^{\omega_1}$, namely $\mathfrak{s} > \aleph_1$. $\blacksquare$
