---
name: Uniform-height cones and semiregularity
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.semiregular, result.semiregular]
  - [~result.semiregular, arg1.semiregular]
status: lean
lean: TopologyByExample.UniformCone.semiregularSpace_iff
lean_proof: "⟨fun h ↦ TopologyByExample.UniformCone.semiregularSpace_iff.mpr h, fun h ↦ TopologyByExample.UniformCone.semiregularSpace_iff.mp h⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is
[semiregular](../properties/semiregular.md) if and only if $X$ is.

## Proof

Write $v$ for the apex and $h$ for the height function of the
[uniform-height cone](../operators/uniform-cone.md) $C_u(X)$, so that
$C_u(X)\setminus\{v\}=X\times(0,1]$ is an open subspace with the product topology.

*The cone over a semiregular space is semiregular.* If $X$ is empty, then $C_u(X)=\{v\}$ is semiregular. Let $X$ be nonempty and
semiregular. The interval $(0,1]$ is metrizable, hence regular and semiregular, so the product
$X\times(0,1]$ is [semiregular](product-semiregular.md). Let $W$ be
open in the cone and $z\in W$.

If $z=v$, choose $\varepsilon>0$ with $\{h<\varepsilon\}\subseteq W$, and let $O$ be the interior of the closure of
$\{h<\varepsilon/2\}$. The set $O$ is regular open, contains $v$, and is contained in
$\{h\leq\varepsilon/2\}\subseteq W$.

If $z=(x,t)$, choose a regular open subset $O$ of $X\times(0,1]$ with
$z\in O\subseteq W\cap\{h>t/2\}$. Let $O'$ be the interior of the closure of $O$ in the cone. The
closure of $O$ lies in $\{h\geq t/2\}$, so $v\notin O'$. Since $X\times(0,1]$ is an open subspace of the cone,
the set $O'$ is also the interior of the closure of $O$ in $X\times(0,1]$, which is $O$. So $O$ is regular open
in the cone.

*The base of a semiregular cone is semiregular.* Suppose that $C_u(X)$ is semiregular. The trace of a regular open set on an open subspace is regular
open there, so $X\times(0,1]$ is semiregular. A nonempty factor of a semiregular product is
[semiregular](product-semiregular-reflection.md), so $X$ is semiregular. If $X$ is empty there is nothing to
prove. $\blacksquare$
