---
name: 'All permutations on an infinite subset force noncommuting homeomorphisms'
kind: general
concerns:
  properties: [abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.FullPermutationActions.not_abelian
---
## Statement

If every permutation of an infinite subset of $X$ extends to a
self-homeomorphism of $X$, then its [homeomorphism group](../properties/abelian-homeomorphism-group.md)
is nonabelian.

## Proof

Take three distinct points $a,b,c$ of the subset. Extend the swaps
of $a,b$ and of $b,c$ separately. Applying the first map and then the
second sends $a$ to $c$. The other order sends $a$ to $b$. $\blacksquare$
