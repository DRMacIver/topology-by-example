---
name: 'Backward orbits are copies of the rationals'
status: lean
lean: TopologyByExample.homeomorph_rat_backwardSaturation
order: 55
---
## Statement

If $y\in J_c$ then $\bigcup_{n\ge0} f_c^{-n}(\{y\})$ with the
subspace topology is homeomorphic to $\mathbb Q$.

## Proof

The union contains $y$ and is countable, since each step uses at
most two preimages per point. Its [closure is $J_c$](backward-orbits.md),
which is [perfect](perfect.md). Apply the
[countable subspace criterion](../../../theorems/countable-perfect-closure.md). $\blacksquare$
