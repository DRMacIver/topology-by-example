---
name: Closed compact sets in uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.kc-square, result.kc-square]
  - [~result.kc-space, arg1.kc-space]
status: lean
lean: TopologyByExample.UniformCone.kcSquare
lean_proof: "⟨fun _ ↦ TopologyByExample.UniformCone.kcSquare, fun _ ↦ by_contra fun h ↦ TopologyByExample.UniformConeSequentialLimits.not_kcSpace_uniformCone h inferInstance⟩"
---
## Statement

If $X$ [has a KC square](../properties/kc-square.md), so does its [uniform-height
cone](../operators/uniform-cone.md) $C_u(X)$. If $C_u(X)$ is a [KC
space](../properties/kc-space.md), so is $X$.

## Proof

A space has a KC square exactly when all its compact subspaces are [closed and
Hausdorff](../properties/kc-square.md). Let $X$ have this property, and let $C\subseteq C_u(X)$ be
compact. Write $v$ for the apex and $h$ for the height function. For $0<s\le1$ the set
$C_s=C\cap\{h\ge s\}$ is compact, and its projection $P_s$ to $X$ is compact, hence closed and
Hausdorff.

*$C$ is closed.* Let $(x,t)\notin C$ with $t>0$, and put $s=t/2$. The compact set $C_s$ is closed in
the Hausdorff space $P_s\times[s,1]$, which is closed in $X\times[s,1]$. So the complement of $C_s$
in the open set $X\times(s,1]$ is an open set containing $(x,t)$ and missing $C$. If $v\notin C$,
then $h$ is positive on $C$ and, when $C\ne\varnothing$, attains a minimum $m>0$ there. The set
$\{h<m\}$ is a neighbourhood of $v$ missing $C$.

*$C$ is Hausdorff.* Points at different heights are separated by $h$. Two distinct points of $C$ at
the same height have height $t>0$. With $s=t/2$ they are separated by disjoint open subsets of the
Hausdorff subspace $C_s$. Intersecting these with $\{h>s\}$ gives disjoint open subsets of $C$.

*Second statement.* The set $X\times\{1\}$ is a closed subspace of $C_u(X)$ homeomorphic to $X$. A
compact subset of it is closed in $C_u(X)$ if the cone is a KC space, and so is closed in
$X\times\{1\}$. $\blacksquare$
