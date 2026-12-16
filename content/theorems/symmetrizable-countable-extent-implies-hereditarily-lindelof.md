---
name: 'Symmetrizable spaces of countable extent are hereditarily Lindelöf'
kind: implication
hypotheses: [symmetrizable, countable-extent]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.Develop.hereditary_of_symm_extent
cross_ids:
  pi-base: [T000627]
---
## Statement

Every symmetrizable space of countable extent is hereditarily Lindelöf.

## Proof

Well-order a family of open sets $U_i$. Assign each point of their
union to the first member containing it. For a fixed $n$, choose one
point $x_i$ assigned to $U_i$ with $B_n(x_i)\subseteq U_i$ whenever
possible, using a decreasing symmetric system of balls.

Every point $y$ has a ball meeting at most one chosen point. Outside
the union $B_n(y)$ meets none by symmetry. If $y$ is assigned to $U_j$,
then $B_n(y)$ misses the points chosen at earlier indices by symmetry,
and $U_j$ misses those chosen later. Take a smaller ball inside both.

The chosen set is closed and discrete. Indeed, every subset is closed,
since each point of its complement has a ball missing that subset,
shrinking once more if necessary to exclude a single other point.
Countable extent therefore makes the chosen set countable. The indices
used over all $n$ are countable and include every index with an assigned
point. This gives a countable subfamily with the same union.
$\blacksquare$
