---
name: Vertex singletons form a locally finite family
kind: general
concerns:
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.locallyFinite_vertices
---
## Statement

In the [finite support extension](../operators/finite-support-extension.md)
$F(X)$, the family of singletons $\{v_A\}$ indexed by all finite
$A\subseteq X$ is locally finite.

## Proof

Each original point has the [open neighbourhood $X$](finite-support-extension-open-embedding.md)
meeting no vertex. At $v_A$ the set
$$
X\cup\{v_B:B\subseteq A\}
$$
is open by the definition of the topology. It contains only finitely
many vertices since $A$ has only finitely many subsets. $\blacksquare$
