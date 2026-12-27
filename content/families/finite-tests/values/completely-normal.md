---
property: completely-normal
when: [universal]
value: true
status: lean
lean: TopologyByExample.FiniteTests.Data.completelyNormal
lean_proof: 'TopologyByExample.FiniteTests.Data.completelyNormal D (D.normal_of_universal h_universal)'
---
Suppose $F\cap\overline G=\overline F\cap G=\varnothing$.
Take disjoint open $U,V$ around the sides of the
[cut](../results/cut-test.md) $F\cap Y$. The sets
$F\cup(U\setminus\overline G)$ and
$G\cup(V\setminus\overline F)$ are disjoint.
Every tip in either set lies in its displayed open part.
The records are isolated, so the sets are open. $\blacksquare$
