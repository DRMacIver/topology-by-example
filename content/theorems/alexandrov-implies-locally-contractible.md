---
name: 'Smallest open neighbourhoods are contractible'
kind: implication
hypotheses: [alexandrov]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.LocalHomotopy.local_of_alexandrov
cross_ids:
  pi-base: [T000848]
---
## Statement

Every Alexandrov space is locally contractible.

## Proof

The smallest open neighbourhood $U$ of $x$ has no proper open
subset containing $x$. Keep every point of $U$ fixed until time
one, then send all points to $x$. This homotopy is continuous,
since the inverse image of each proper open subset $V$ of $U$
is $[0,1)\times V$.
$\blacksquare$
