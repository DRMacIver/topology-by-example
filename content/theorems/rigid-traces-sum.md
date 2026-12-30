---
name: 'A sum of dense clopen trace refinements is rigid exactly when distinct sets have dense symmetric difference'
kind: general
concerns:
  properties: [rigid, extremally-disconnected]
status: lean
lean: TopologyByExample.RigidTraces.sum_criterion
---
## Statement

Take any family $(S_i)_{i\in I}$ of dense subsets of ordinary Baire
space, with [rigid clopen trace refinements](rigid-clopen-traces.md)
using the same point ultrafilters. Their topological sum is
[rigid](../properties/rigid.md) exactly when $S_i\mathbin{\triangle}S_j$
is dense for all distinct $i,j$.

## Proof

Assume all the symmetric differences are dense. If an
autohomeomorphism takes a point in summand $i$ to one in summand
$j$, intersect summand $i$ with the inverse image of summand $j$.
This gives a nonempty open piece of $i$ homeomorphic to an open
piece of $j$. The [open piece test](rigid-traces-open-pieces.md)
forces $i=j$. Every summand is therefore preserved, and each is
itself rigid.

If one symmetric difference fails to be dense, the same test gives
two homeomorphic nonempty clopen pieces in distinct summands. Use
the homeomorphism and its inverse to exchange the pieces, fixing
the clopen remainder. This moves every point in either piece. $\blacksquare$
