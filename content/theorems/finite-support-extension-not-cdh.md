---
name: Finite support extensions are not countable dense homogeneous
kind: transfer
operator: finite-support-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~arg1.separable, ~result.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_cdh
lean_proof: "fun _ _ ↦ TopologyByExample.FiniteSupportExtension.not_cdh"
---
## Statement

The [finite support extension](../operators/finite-support-extension.md) of a nonempty
[separable](../properties/separable.md) [T₁](../properties/t1.md) space is not [countable dense
homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D$ be a countable dense subset of $X$, and let $v_A$ denote the vertex with support $A$. A
nonempty open subset of the extension $F(X)$ has nonempty trace on $X$ or contains a vertex, and in
the second case it contains $v_\varnothing$. Thus $E=D\cup\{v_\varnothing\}$ is dense. Fix $x\in X$.
The set $E'=E\cup\{v_{\{x\}}\}$ is also countable and dense.

Say that $z$ *lies below* $u$ if every open set containing $u$ contains $z$. Homeomorphisms preserve
this relation. No two distinct points of $E$ are related. Indeed, $\{v_\varnothing\}$ is open, so
only $v_\varnothing$ itself lies below $v_\varnothing$. The set $X$ is an open T₁ subspace, so only
$y$ itself lies below a point $y\in X$. On the other hand, $E'$ contains the distinct points
$v_\varnothing$ and $v_{\{x\}}$, and $v_\varnothing$ lies below $v_{\{x\}}$. So no homeomorphism of
$F(X)$ maps $E$ onto $E'$. $\blacksquare$
