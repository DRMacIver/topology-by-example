---
name: 'Separable spaces of countable $\pi$-character have countable $\pi$-weight'
kind: implication
hypotheses: [countable-pi-character, separable]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.c2_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.c2_2 _ _ inferInstance inferInstance)"
---
## Statement

Separable spaces of countable $\pi$-character have countable $\pi$-weight.

## Proof

Choose a countable dense set $D$ and a countable local $\pi$-base at each point of $D$. Their union
is countable. Every nonempty open set contains a point of $D$, so it contains a member of that
point’s local $\pi$-base. $\blacksquare$
