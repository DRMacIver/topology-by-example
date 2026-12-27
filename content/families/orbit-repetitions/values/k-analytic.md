---
property: k-analytic
value: true
when: [compact, fsigma-orbits]
status: lean
lean: TopologyByExample.OrbitRepetition.compactlyAnalytic
lean_proof: 'TopologyByExample.OrbitRepetition.compactlyAnalytic h_fsigma_orbits'
---
Write each orbit $Q$ as $\bigcup_k F_{Q,k}$ with $F_{Q,k}$ closed.
Let $S$ consist of all functions assigning to each pair $(Q,n)$ of
an orbit and a natural number a pair $(i,k)$ of natural numbers.
Give $S$ the product topology with discrete factors. It is Polish
because there are only countably many pairs $(Q,n)$.

Consider those $(s,x)\in S\times X^{\mathbb N}$ satisfying
$$
 x_{n+i+1}\in F_{Q,k}\qquad\text{whenever }s(Q,n)=(i,k).
$$
These conditions define a closed subset, since a violation specifies
one value of $s$ and an open condition on one entry of $x$.
The second projection maps this set onto $R(X)$. Indeed the
conditions witness a visit to each orbit after every index, and
one can choose such witnesses for any repetition.

Both the [Polish space](../../../theorems/polish-implies-k-analytic.md)
$S$ and the [compact product](../../../theorems/sigma-compact-implies-k-analytic.md)
$X^{\mathbb N}$ are K-analytic. The property passes to
[their product](../../../theorems/product-k-analytic.md), to its
[closed subspace](../../../theorems/k-analytic-closed-subspaces.md)
and to the [continuous image](../../../theorems/k-analytic-continuous-images.md)
$R(X)$. $\blacksquare$
