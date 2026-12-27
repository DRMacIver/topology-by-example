---
name: 'The space of parabolic parameters'
status: lean
lean: TopologyByExample.homeomorph_rat_quadraticParabolicSet
order: 52
---
## Statement

The parabolic parameters, those with a cycle whose multiplier is
a root of unity, form a subspace homeomorphic to $\mathbb Q$.

## Proof

These parameters are [algebraic](algebraic-parabolic.md), hence
countable. Their [closure is $B$](parabolic.md), a nonempty
[perfect set](perfect.md). Apply the
[countable subspace criterion](../../../theorems/countable-perfect-closure.md). $\blacksquare$
