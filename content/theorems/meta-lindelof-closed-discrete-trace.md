---
name: 'Closed discrete traces on separable subspaces of meta-Lindelöf spaces'
kind: general
concerns:
  properties: [meta-lindelof]
status: lean
lean: TopologyByExample.SplitSequences.discrete_trace
---
## Statement

Let $D$ be a closed discrete subset of a
[meta-Lindelöf](../properties/meta-lindelof.md) space.
For every countable set $T$, the intersection $D\cap\overline T$
is countable.

## Proof

All open sets meeting $D$ at most once form a cover, by
closedness and discreteness. Take a point-countable open refinement.
Only countably many of its members meet $T$, and these cover
$\overline T$ since each member is open. Each such member contains
at most one point of $D$, proving countability. $\blacksquare$
