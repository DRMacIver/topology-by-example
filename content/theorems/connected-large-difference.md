---
name: 'Nonempty proper relatively open subsets of connected subspaces of completely regular spaces have at least $\mathfrak c$ points'
kind: general
concerns:
  properties: [connected, completely-regular]
status: lean
lean: TopologyByExample.SequenceApex.large_difference
---
## Statement

Let $A$ be a [connected](../properties/connected.md) subspace of
a [completely regular](../properties/completely-regular.md) space.
Every nonempty proper relatively open subset of $A$ has at least
$\mathfrak c$ points.

## Proof

Write the relatively open subset as $A\setminus F$ with $F$ closed.
Choose $x$ in this difference and a continuous function to $[0,1]$
taking $x$ to zero and all of $F$ to one.
The function takes both values on $A$, so its image there is $[0,1]$.
Every value in $[0,1)$ occurs on $A\setminus F$. $\blacksquare$
