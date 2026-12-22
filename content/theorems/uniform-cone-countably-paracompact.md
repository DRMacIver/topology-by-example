---
name: Uniform-height cones and countable paracompactness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.UniformCone.countablyParacompactSpace_iff
lean_proof: "⟨fun h ↦ TopologyByExample.UniformCone.countablyParacompactSpace_iff.mpr h, fun h ↦ TopologyByExample.UniformCone.countablyParacompactSpace_iff.mp h⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [countably paracompact](../properties/countably-paracompact.md)
if and only if $X$ is.

## Proof

Write $v$ for the apex and $h$ for the height function of the
[uniform-height cone](../operators/uniform-cone.md) $C_u(X)$, so that
$C_u(X)\setminus\{v\}=X\times(0,1]$ is an open subspace with the product topology.

*The cone over a countably paracompact space is countably paracompact.* Suppose that $X$ is countably paracompact and let $\mathcal U$ be a countable open cover of $C_u(X)$. Choose
$U_0\in\mathcal U$ and $\delta>0$ with $v\in U_0$ and $\{z:h(z)<\delta\}\subseteq U_0$. The interval
$(0,1]$ is σ-compact, locally compact and Hausdorff, so $X\times(0,1]$ is countably paracompact by the theorem on
[products with such a factor](product-sigma-locally-compact-covering.md). The traces of the members of
$\mathcal U$ on $X\times(0,1]$ therefore have a locally finite open refinement $\mathcal V$. Put
$$\mathcal R=\{U_0\}\cup\{V\cap\{h>\delta/2\}:V\in\mathcal V\}.$$
The members of $\mathcal R$ are open, and each lies in a member of $\mathcal U$. They cover the cone, since the
points of height less than $\delta$ belong to $U_0$. The set
$\{h<\delta/2\}$ is a neighbourhood of the apex meeting no member of $\mathcal R$ except possibly $U_0$. Every other
point has an open neighbourhood in $X\times(0,1]$ meeting finitely many members of $\mathcal V$, and this
neighbourhood is open in the cone. So $\mathcal R$ is locally finite.

*The base of a countably paracompact cone is countably paracompact.* The base $X\times\{1\}$ is a closed subspace of the cone homeomorphic to $X$, and countable paracompactness passes to
closed subspaces. $\blacksquare$
