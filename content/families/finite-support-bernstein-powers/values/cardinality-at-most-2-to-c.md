---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.FiniteBernsteinPower.card
lean_proof: "by rw [TopologyByExample.FiniteBernsteinPower.card, max_eq_left ((Cardinal.cantor _).le.trans h_large.le)]; exact h_large.not_ge"
---
Each point is determined by a finite list of pairs from $I\times B$.
Since $|B|=\mathfrak c\le |I|$, there are at most $|I|$ such lists.
There are at least $|I|$ points by varying a singleton support, so the
cardinality is exactly $|I|$. $\blacksquare$
