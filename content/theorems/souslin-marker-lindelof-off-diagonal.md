---
name: A Lindelöf criterion off the diagonal of a coloured tree
kind: general
concerns: {properties: [lindelof, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.ProjectiveFree.lindelof_iff
---
## Statement

For a tree $X$ as in the [selection theorem](souslin-marker-control-of-pairs.md),
let $A\subseteq X^2$ miss the diagonal. Then $A$ is
[Lindelöf](../properties/lindelof.md) if and only if some
countable $I\subseteq\omega_1$ distinguishes all its pairs,
meaning that for every $(x,y)\in A$ there is an $i\in I$
with $b_x(i)\ne b_y(i)$.

## Proof

The sets of pairs differing at a given bit form an open
cover since the codes are injective. Lindelöfness gives
the required countable set.

Conversely, take the part of $A$ distinguished by a single
coordinate. For an open cover of this part, use the
[selection theorem](souslin-marker-control-of-pairs.md)
at that coordinate. The remaining points lie in countably
many rows and columns, those for the nodes below the selected
level. Each line is homeomorphic to the
[hereditarily Lindelöf space $X$](souslin-colours-hereditarily-lindelof.md),
so the remaining part also has a countable subcover.
Now take the countable union over $I$. $\blacksquare$

The criterion passes to every subset of $A$, so if $A$ is
Lindelöf, then it is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
