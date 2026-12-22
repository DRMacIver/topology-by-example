---
name: 'Countable unions of closed sets in sequentially discrete pseudoradial spaces'
kind: implication
hypotheses: [pseudoradial, sequentially-discrete]
conclusion: p-space
status: lean
lean: TopologyByExample.SequenceLimits.pspace
cross_ids:
  pi-base: [T000538]
---
## Statement

Every sequentially discrete pseudoradial space is a P-space.

## Proof

Suppose a well-ordered net in a countable union of closed sets
converges outside the union. For each closed set choose an index from
which the net avoids that set. These indices are cofinal, since any
common upper bound would index a point outside the union. Taking
successive maxima gives a sequence of terms converging outside the
union, impossible since convergent sequences are eventually equal to
their limits. By pseudoradiality the union is closed. Taking complements
gives the claim. $\blacksquare$
