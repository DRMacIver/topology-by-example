---
name: Uniform-height cones and metacompactness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
status: lean
lean: TopologyByExample.UniformCone.metacompactSpace_iff
lean_proof: "⟨fun h ↦ TopologyByExample.UniformCone.metacompactSpace_iff.mpr h, fun h ↦ TopologyByExample.UniformCone.metacompactSpace_iff.mp h⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [metacompact](../properties/metacompact.md)
if and only if $X$ is.

## Proof

Write $v$ for the apex and $h$ for the height function of the
[uniform-height cone](../operators/uniform-cone.md) $C_u(X)$, so that
$C_u(X)\setminus\{v\}=X\times(0,1]$ is an open subspace with the product topology.

*The cone over a metacompact space is metacompact.* Suppose that $X$ is metacompact and let $\mathcal U$ be an open cover of $C_u(X)$. Choose
$U_0\in\mathcal U$ and $\delta>0$ with $v\in U_0$ and $\{z:h(z)<\delta\}\subseteq U_0$. The interval
$(0,1]$ is σ-compact, locally compact and Hausdorff, so $X\times(0,1]$ is metacompact by the theorem on
[products with such a factor](product-sigma-locally-compact-covering.md). The traces of the members of
$\mathcal U$ on $X\times(0,1]$ therefore have a point-finite open refinement $\mathcal V$. Put
$$\mathcal R=\{U_0\}\cup\{V\cap\{h>\delta/2\}:V\in\mathcal V\}.$$
The members of $\mathcal R$ are open, and each lies in a member of $\mathcal U$. They cover the cone, since the
points of height less than $\delta$ belong to $U_0$. The apex lies only in $U_0$, and every other point lies in finitely
many members of $\mathcal V$, so $\mathcal R$ is point-finite.

*The base of a metacompact cone is metacompact.* The base $X\times\{1\}$ is a closed subspace of the cone homeomorphic to $X$, and metacompactness passes to
closed subspaces. $\blacksquare$
