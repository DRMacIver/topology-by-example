---
name: Homeomorphisms of a sum of pairwise nonhomeomorphic connected spaces
kind: general
status: lean
lean: TopologyByExample.SumPieces.homeomorphisms_sum
concerns:
  properties: [connected]
---
## Statement

Let $(A_i)_{i\in I}$ be a family of [connected](../properties/connected.md) nonempty spaces that are pairwise not homeomorphic. Let $Z$ be their disjoint
sum. Then every homeomorphism $f$ of $Z$ satisfies $f(A_i)=A_i$ for all $i\in I$. So the homeomorphisms of $Z$ are exactly the unions of
homeomorphisms of the spaces $A_i$.

## Proof

The sets $A_i$ are connected, open and closed in $Z$, so they are the components of $Z$. A homeomorphism $f$ maps $A_i$ onto
a component $A_j$. Then $A_i$ and $A_j$ are homeomorphic, and $i=j$. Conversely, a union of homeomorphisms of the open sets $A_i$ is a homeomorphism.
$\blacksquare$
