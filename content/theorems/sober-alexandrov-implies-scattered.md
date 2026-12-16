---
name: 'Sober Alexandrov spaces are scattered'
kind: implication
hypotheses: [sober, alexandrov]
conclusion: scattered
status: lean
lean: TopologyByExample.scattered_of_sober_alexandrov
cross_ids:
  pi-base: [T000929]
---
## Statement

Every [sober](../properties/sober.md) [Alexandrov](../properties/alexandrov.md) space is [scattered](../properties/scattered.md).

## Proof

Order points by $x\le y$ when $x\in\overline{\{y\}}$. Open sets are
upward closed, and the least open neighbourhood of each point is its
principal upper set. A strictly increasing sequence would have irreducible
closure, since two open sets meeting the sequence both contain a tail.
By sobriety its closure would be the closure of a point $p$. Every term
would then be below $p$, while the least open neighbourhood of $p$ must
meet the sequence. This forces some term to equal $p$, a contradiction.

Thus every nonempty subset has a maximal point, whose least open
neighbourhood isolates it in the subset. $\blacksquare$
