---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.containsBetaNat_of_ch
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.not_containsBetaNat_of_ne_ch
---
Under the continuum hypothesis, $[0, 1]^{\omega_1}$ contains $\{0, 1\}^{\omega_1} \cong \{0, 1\}^{\mathbb{R}}$ and therefore contains $\beta\mathbb{N}$. Under $\neg\mathrm{CH}$, $[0, 1]^{\omega_1}$ has a basis of cardinality $\aleph_1 < \mathfrak{c}$ and therefore cannot contain $\beta\mathbb{N}$. $\blacksquare$
