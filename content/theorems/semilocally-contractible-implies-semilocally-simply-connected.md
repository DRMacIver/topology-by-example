---
name: 'Contracting a neighbourhood kills its loops'
kind: implication
hypotheses: [semilocally-contractible]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.semi_simple
cross_ids:
  pi-base: [T000874]
---
## Statement

Every semilocally contractible space is semilocally simply connected.

## Proof

Choose a neighbourhood of $x$ whose inclusion is homotopic to
a constant map. Let $q$ be the path traced by $x$ during this
homotopy. For a loop $p$ in the neighbourhood based at $x$, the
homotopy sweeps out a square showing that following $p$ by $q$
is homotopic relative to the endpoints to $q$ alone. Appending
the reverse of $q$ and cancelling the backtracking shows that
$p$ contracts in the whole space with its base point fixed.
$\blacksquare$
