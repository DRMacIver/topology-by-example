---
property: finitely-generated-fundamental-group
value: false
when: [nonabelian]
status: lean
lean: TopologyByExample.AttachedRay.infinite_generators
lean_proof: "TopologyByExample.AttachedRay.infinite_generators A h_nonabelian"
---
Take any finite list of loops based at $(0,b)$.
Their images are compact, so some integer $n$ exceeds all their heights.
The [retraction](../index.md) onto the copy at $n$ kills each of
their classes. Its induced homomorphism is nevertheless onto.
To lift a loop in that copy, travel along the ray from zero to $n$,
traverse the loop and return along the ray. The two extra paths
project to constant paths. Since $\pi_1(B,b)$ is nonabelian, it is
nontrivial, so the list cannot generate. $\blacksquare$
