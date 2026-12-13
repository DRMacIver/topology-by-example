---
value: true
status: lean
lean: TopologyByExample.CHBouquet.Ordinal.hasCountableDispersionSet
lean_proof: TopologyByExample.CHBouquet.Ordinal.hasCountableDispersionSet required_pos_ch
---
## Proof

The set $D$ of shared ports is countable because the core of the metric model copy is countable. Removing all ports other than the distinguished port $p_0$ from the metric amalgam leaves a totally disconnected subspace: for each totally disconnected piece, the pasting lemma produces a continuous retraction sending all other pieces to $p_0$, forcing every connected subset to be a singleton. By continuity of the coordinatewise projection to the model copy, every connected subset of the complement of $D$ maps to a single point; its fibre is either the totally disconnected base $\omega_1$ or a discrete set of bulk points, so every connected subset outside $D$ is a singleton. $\blacksquare$
