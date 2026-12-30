---
property: dense-isolated-points
value: true
status: lean
lean: TopologyByExample.FenceArms.dense_isolated
lean_proof: 'TopologyByExample.FenceArms.dense_isolated Filter.hyperfilter_le_cofinite'
---
A point $(i,n)$ with $n$ odd is maximal on its arm, so it is isolated.
Every neighbourhood of $p$ meets each arm. Indeed, a set $C$ as in the
[definition](../index.md) contains infinitely many points of the arm, while
the neighbourhood omits only finitely many points of $C$. So every nonempty
open set contains an arm point. If this point is $(i,n)$ with $n$ even, the
open set also contains the isolated point $(i,n+1)$. $\blacksquare$
