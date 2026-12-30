---
name: 'The strongly Choquet subspaces'
order: 40
status: lean
lean: TopologyByExample.RigidTraces.strong_tests
---
## Statement

For $A\subseteq X$ the following are equivalent.

* $A$ is [strongly Choquet](../../../properties/strongly-choquet.md).
* $A$ is $G_\delta$ in $X$.
* $\overline{\pi[A]}\setminus\pi[A]$ is meagre in ordinary Baire
  space, taking ordinary closure.

In particular, for dense subspaces the test is simply that the
ordinary projection is residual.

## Proof

The [category criterion](../../../theorems/strong-choquet-clopen-traces.md)
gives the equivalence of the first and third conditions. For the
second, note that the diagonal of $X$ is $G_\delta$ by continuity
and injectivity of $\pi$. The [countable π-base](../countable-pi-weight.md)
implies the countable chain condition. Thus
[every closed set is $G_\delta$](../../../theorems/ccc-quasi-regular-nodec-imply-gdelta-space.md)
since $X$ is zero-dimensional and nodec. Apply the
[strong Choquet subspace theorem](../../../theorems/strong-choquet-nodec-subspaces.md).

A dense subspace projects to a dense set, so the ordinary closure
in the third test is then the entire space. $\blacksquare$
