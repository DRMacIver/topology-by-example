---
name: 'Acyclicity from contractible subspaces containing compact sets'
kind: general
concerns: {properties: [acyclic, contractible]}
status: lean
lean: TopologyByExample.AcyclicSpace.of_compact_subsets
---
## Statement

If every compact subset of $X$ lies in a
[contractible](../properties/contractible.md) subspace, then $X$ is
[acyclic](../properties/acyclic.md).

## Proof

Apply the hypothesis to the empty set to see that $X$ is nonempty,
then to each pair of points to obtain paths between them.

Let $c$ be an integral singular cycle of positive dimension. The union of the
images of its finitely many simplices is compact, hence lies in a contractible
subspace $U$. Regard $c$ as a chain in $U$. Its boundary there is zero,
since the inclusion $U\hookrightarrow X$ induces an injection on chains
and commutes with the boundary. Thus $c$ bounds in $U$ by contractibility,
and the same bounding chain works in $X$. $\blacksquare$
