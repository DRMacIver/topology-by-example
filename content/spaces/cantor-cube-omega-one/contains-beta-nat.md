---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.containsBetaNat_of_ch
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch
---
Under the continuum hypothesis, $\aleph_1 = \mathfrak{c}$, so $\{0, 1\}^{\omega_1} \cong \{0, 1\}^{\mathbb{R}}$ contains $\beta\mathbb{N}$. If $\mathrm{CH}$ fails, then $\{0, 1\}^{\omega_1}$ has a basis of size $\aleph_1 < \mathfrak{c}$, whereas every compact space containing $\beta\mathbb{N}$ has weight at least $\mathfrak{c}$. $\blacksquare$
