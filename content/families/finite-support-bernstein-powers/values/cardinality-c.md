---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.FiniteBernsteinPower.card
lean_proof: "by rw [TopologyByExample.FiniteBernsteinPower.card, max_eq_left (h_continuum.ge)]; exact h_continuum"
---
Each point is determined by a finite list of pairs from $I\times B$.
Since $|B|=\mathfrak c\le |I|$, there are at most $|I|$ such lists.
There are at least $|I|$ points by varying a singleton support, so the
cardinality is exactly $|I|$. $\blacksquare$
