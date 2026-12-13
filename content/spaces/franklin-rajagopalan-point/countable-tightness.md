---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_countablyTightSpace_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TailCleanup2MainClosures.franklinRajagopalanPoint_not_countablyTightSpace_of_towerNumber_ne
---
The space is countably tight if and only if $\mathfrak{t} = \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Every point other than $\infty$ has a countable neighbourhood base, and every neighbourhood of $\infty$ meets a subset $A$ outside $\{\infty\}$ only through $A \cap \mathbb{N}$, which is already countable. Hence $\infty \in \overline{A}$ implies $\infty \in \overline{A \cap \mathbb{N}}$, so the space is countably tight. $\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $\tau > \omega_1$, so the open subspace of ordinal indices contains $\omega_1$ in the closure of $\{\alpha : \alpha < \omega_1\}$ without $\omega_1$ lying in the closure of any countable subset of it. Thus the space is not countably tight. $\blacksquare$
