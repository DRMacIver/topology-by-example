---
property: strongly-locally-homogeneous
value: false
status: lean
lean: TopologyByExample.BernsteinCross.not_local
lean_proof: 'TopologyByExample.BernsteinCross.not_local A'
when: [two]
---
Choose distinct indices $i,j$ and nonzero $a\in G_i$, $b\in G_j$.
Let $W$ consist of the tuples with $x_i\ne a$ and $x_j\ne b$.
Any homeomorphism supported in $W$ is the [identity](../results/support.md).
Strong local homogeneity would give an open neighbourhood of zero
inside $W$ in which every point can be moved to zero by such a
homeomorphism. This would isolate zero in a nontrivial connected space. $\blacksquare$
