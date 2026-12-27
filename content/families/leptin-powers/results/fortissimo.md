---
name: 'A continuous map onto the Fortissimo square'
order: 14
status: lean
lean: TopologyByExample.Leptin.pair_quotient
---
## Statement

Every $Y$ admits a continuous surjection onto the square of the
Fortissimo space on $\omega_1$. The latter space has isolated
countable ordinals and one extra point whose neighbourhoods have
countable complement.

## Proof

In one fixed row use two disjoint sets of columns each indexed
by $\omega_1$. For each set read the first occupied column,
returning the extra point if none is occupied. Prescribing a hit
at $\alpha$ requires tests only up to and including $\alpha$,
a countable set. Around an array giving the extra point, exclude
any prescribed countable set of hits by testing that those
columns remain unoccupied. This proves continuity. Any pair
of answers is realised with at most two occupied cells. $\blacksquare$
