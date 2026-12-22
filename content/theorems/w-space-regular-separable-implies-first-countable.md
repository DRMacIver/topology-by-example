---
name: 'Countable histories for the neighbourhood game'
kind: implication
hypotheses: [w-space, regular, separable]
conclusion: first-countable
status: lean
lean: TopologyByExample.SequenceLimits.first
cross_ids:
  pi-base: [T000581]
---
## Statement

Every regular separable W-space is first countable.

## Proof

Fix a winning neighbourhood strategy at $x$ and a countable dense
set $D$. Take the interiors of all moves prescribed after finite histories
of points in $D$. This countable family is a neighbourhood base at $x$.
Indeed, suppose some neighbourhood $V$ contains none of these interiors.
Choose a closed neighbourhood $F$ of $x$ inside $V$. At each round the
interior of the prescribed move has a nonempty open part outside $F$.
Reply with a point of $D$ there. The resulting play misses $F$ entirely,
contradicting convergence to $x$. $\blacksquare$
