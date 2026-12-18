---
value: true
status: lean
lean: instance
---
## Proof

The space $X$ is [normal and every open subset is a countable union
of closed sets](../scattered-rank-single-quotient/perfectly-normal.md).
The map $q$ is closed because saturating a closed set adds at most two
closed fibres. Thus every open subset of $Z$ is a countable union of closed
sets, by taking such a representation of its preimage and applying $q$.
Equivalently, every closed subset is a $G_\delta$.

For disjoint closed subsets of $Z$, choose disjoint open neighbourhoods
$U,V$ of their preimages. Then $Z\setminus q(X\setminus U)$ and
$Z\setminus q(X\setminus V)$ are open neighbourhoods of the original sets.
No nonempty fibre can lie in both $U$ and $V$, so they are disjoint.
$\blacksquare$
