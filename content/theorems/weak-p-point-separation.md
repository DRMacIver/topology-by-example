---
name: Separating two countable families of weak P-points
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.exists_split
---
## Statement

For disjoint countable sets $A,B$ of [weak $P$-points](weak-p-point-projection.md) in the
remainder of a discrete set $X$, there is $D\subseteq X$ such
that $D\in p$ for all $p\in A$ and $X\setminus D\in q$ for
all $q\in B$.

## Proof

Enumerate $A\cup B$ without repetition. For each $p$ choose
$U_p\in p$ belonging to no other ultrafilter on the list. Delete
from $U_p$ the union of its finitely many predecessors. Each
remainder belongs to its own ultrafilter and the remainders are
pairwise disjoint. Take the union of the remainders for $A$. $\blacksquare$
