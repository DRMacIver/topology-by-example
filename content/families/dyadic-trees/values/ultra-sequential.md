---
property: sequential
value: false
when: [ultra]
status: lean
lean: TopologyByExample.DyadicTree.not_sequential
lean_proof: 'by obtain ⟨G, rfl⟩ := h_ultra; exact TopologyByExample.DyadicTree.not_sequential'
---
A sequence converging to an ordinary point eventually avoids the tip
since [the tip is closed](t1.md). The remaining tail together with its
limit is compact, hence [finite](kc-square.md). The sequence is
therefore eventually equal to its limit.

The complement of $(\varepsilon,0)$ is consequently sequentially closed.
It is not closed, since every neighbourhood of $(\varepsilon,0)$
contains children of this point. $\blacksquare$
