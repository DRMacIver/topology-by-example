---
property: submaximal
value: false
status: lean
lean: TopologyByExample.FenceArms.not_submaximal
lean_proof: 'TopologyByExample.FenceArms.not_submaximal Filter.hyperfilter_le_cofinite'
---
Let $D$ consist of $p$ and all points $(i,n)$ with $n$ odd. It contains all
[isolated points, which are dense](dense-isolated-points.md), so $D$ is
dense. If $D$ were open, the set of all $(i,n)$ with $n$ even would be
[small](../index.md), as shown by some set $C$. For any one arm $i$ the set
$\{n:(i,n)\in C\}$ is in the free ultrafilter, so it is infinite. Hence
infinitely many points $(i,n)$ with $n$ even are within one step of $C$, a
contradiction. So $D$ is dense but not open. $\blacksquare$
