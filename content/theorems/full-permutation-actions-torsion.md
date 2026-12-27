---
name: 'Realising an infinite cycle by a homeomorphism'
kind: general
concerns:
  properties: [torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.FullPermutationActions.not_torsion
---
## Statement

If every permutation of an infinite subset of $X$ extends to a
self-homeomorphism of $X$, then its [homeomorphism group](../properties/torsion-homeomorphism-group.md)
contains an element of infinite order.

## Proof

Pick distinct points $p_k$ indexed by $k\in\mathbb Z$ in the subset.
Send each $p_k$ to $p_{k+1}$ and fix the remaining points of the subset.
Any homeomorphism extending this permutation sends $p_0$ to $p_n$ after
$n$ iterations. No positive iterate is the identity. $\blacksquare$
