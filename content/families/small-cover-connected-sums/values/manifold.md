---
property: topological-manifold
value: true
status: lean
lean: TopologyByExample.BlowUp.CoverExample.manifold
lean_proof: TopologyByExample.BlowUp.CoverExample.manifold r
---
The [charts](../results/charts.md) have dimension $4(r+9)$.
The space is Hausdorff as a subspace of the product of its two
summands. By the [finite cell structure](cw.md), the finite
disjoint union of the characteristic disks gives a compact
metric space $K$ with a continuous surjection $q:K\to C_r$.
For each finite union $V$ of members of a countable base of $K$,
take the open set $C_r\setminus q(K\setminus V)$. These form
a countable base. Indeed, for any point of an open set $W$,
its compact fibre lies in some such $V$ contained in $q^{-1}(W)$.
$\blacksquare$
