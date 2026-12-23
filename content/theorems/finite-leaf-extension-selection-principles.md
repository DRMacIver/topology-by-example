---
name: Selection principles on a private sequence extension
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.rothberger, arg1.rothberger]
  - [result.rothberger, ~arg1.rothberger]
  - [~result.omega-menger, arg1.omega-menger]
  - [result.omega-menger, ~arg1.omega-menger]
  - [~result.omega-rothberger, arg1.omega-rothberger]
  - [result.omega-rothberger, ~arg1.omega-rothberger]
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [result.omega-choose-groupable, ~arg1.omega-choose-groupable]
status: lean
lean: TopologyByExample.FiniteLeafExtension.wins_omega_iff
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.wins_point_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_point_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_omega_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_omega_iff.mpr,
  TopologyByExample.FiniteLeafExtension.wins_omega_iff.mp,
  TopologyByExample.FiniteLeafExtension.wins_omega_iff.mpr,
  TopologyByExample.FiniteLeafExtension.omegaChooseGroupable_iff.mp,
  TopologyByExample.FiniteLeafExtension.omegaChooseGroupable_iff.mpr⟩
---
## Statement

For each of the following properties, the [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ has the property if and only if $X$ has it:
[Rothberger](../properties/rothberger.md), [ω-Menger](../properties/omega-menger.md) and [ω-Rothberger](../properties/omega-rothberger.md), and having
[groupable ω-subcovers](../properties/omega-choose-groupable.md).

## Proof

The space $X$ is a retract of $L(X)$ under the projection $\pi$, and all four properties pass to retracts. Indeed, let
$r\colon Z\to A$ be a retraction. The preimages under $r$ of the members of an open cover or ω-cover of $A$ form a cover of
$Z$ of the same kind. As $r^{-1}(U)\cap A=U$ for each $U\subseteq A$, the sets selected from the preimages, or the blocks of a
groupable subcover, give what is required for $A$.

Let $I$ be a countably infinite indiscrete space with points $0,1,2,\dots$, and let $Y=X\times I$. Write $D(Y)$ for the
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) of $Y$, with points $(y,0)$ and isolated points $(y,1)$.
Map $L(X)$ to $D(Y)$ by sending $x$ to $((x,0),0)$ and $d(x,n)$ to $((x,n),1)$. Map $D(Y)$ to $L(X)$ by sending
$((x,n),0)$ to $x$ and $((x,n),1)$ to $d(x,n)$. Open subsets of $Y$ have the form $U\times I$, so basic neighbourhoods
correspond under these maps up to finitely many isolated points, and both maps are continuous. The composite
$L(X)\to D(Y)\to L(X)$ is the identity, so $L(X)$ is a retract of $D(Y)$.

Every open subset of $Y$ containing $(x,0)$ contains
$\{x\}\times I$. So replacing an open set $U\times I$ by $U$ turns covers of $Y$ into covers of $X$ of the same kind, and
back, and $Y$ has each of the four properties if $X$ does. The properties
[pass to the duplicate](alexandroff-duplicate-selection-lift.md) $D(Y)$, and then to its retract $L(X)$. $\blacksquare$
