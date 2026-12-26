---
value: true
status: lean
lean: TopologyByExample.TailFan.gdeltaDiagonal
lean_proof: TopologyByExample.TailFan.gdeltaDiagonal (TopologyByExample.TailFan.exists_dominating required_pos_ch).choose
---
## Proof

At level $n$ use all single leaves, the tip with every column cut at $n$,
and the basic node neighbourhoods with threshold $n$. Take the union
of the squares of these open sets. The intersection over $n$ is the
diagonal. Distinct non-leaves never occur together, and a given leaf
is eventually excluded at every fixed non-leaf. Two leaves in different
rows can meet only at the tip. Two distinct leaves in the same row can
meet elsewhere only at nodes labelled by one of their finitely many
common prefixes. $\blacksquare$
