---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.RationalBouquet.card
lean_proof: "by rw [TopologyByExample.RationalBouquet.card]; exact h_large.not_ge"
---
For infinite $I$ the bouquet has cardinality $|I|\cdot\aleph_0+1=|I|$,
which here is more than $2^{\mathfrak c}$. $\blacksquare$
