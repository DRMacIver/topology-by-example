---
property: ultranormal
value: true
when: [supported, contains]
status: lean
lean: TopologyByExample.PointwisePerm.Data.restricted_ultranormal
lean_proof: 'TopologyByExample.PointwisePerm.Data.restricted_ultranormal d h_supported h_contains'
---
Given disjoint closed sets $A,B$, choose one point of each in
every cylinder meeting both. Use arbitrary points of the cylinder
for the other choices in the [successive partitions](../results/scheduled-cells.md).
On each branch through a point, some cell misses $A$ or $B$.
Otherwise the two sequences of choices converge to a point of
$A\cap B$. Take the first such cell on each branch. The resulting
partition into open sets has no member meeting both closed sets,
so the union of its members meeting $A$ is clopen and misses $B$. $\blacksquare$
