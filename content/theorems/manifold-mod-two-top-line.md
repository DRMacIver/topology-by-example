---
name: The top homology line of a closed connected manifold modulo two
kind: general
concerns: {properties: [topological-manifold, compact, connected, acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.modTwo_line
---
## Statement

If $X$ is a nonempty compact connected Hausdorff space locally
homeomorphic to $\mathbb R^d$ with $d\ge 2$, then
$H_d(X;\mathbb F_2)\cong\mathbb F_2$.

## Proof

The group is [nonzero](compact-manifold-mod-two-top-homology.md) and
[embeds linearly into $\mathbb F_2$](manifold-top-line-injection.md).
The embedding is an isomorphism. $\blacksquare$
