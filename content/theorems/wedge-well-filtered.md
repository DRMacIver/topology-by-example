---
name: A closed-point wedge is well-filtered iff both summands are
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.well-filtered, ~arg2.well-filtered, result.well-filtered]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.well-filtered, arg1.well-filtered]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.well-filtered, arg2.well-filtered]
status: lean
lean: TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff
lean_proof: >-
  ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mpr ⟨hx, hy⟩,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mp h).1,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.wellFilteredSpace_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
Their [closed-point wedge](../operators/wedge.md) $X\vee Y$ is
[well-filtered](../properties/well-filtered.md) if and only if both summands are.

## Proof

Suppose both summands are well-filtered. Let $\mathcal K$ be a filtered
family of compact saturated subsets of the wedge with intersection
contained in an open set $U$. On either summand, the traces of the
members of $\mathcal K$ are compact because the summand is closed,
and saturated because the specialisation order restricts to subspaces.
These traces form a filtered family with intersection contained in the
trace of $U$. Hence there are $K_X,K_Y\in\mathcal K$ with
$K_X\cap X\subseteq U$ and $K_Y\cap Y\subseteq U$. Any member of
$\mathcal K$ contained in $K_X\cap K_Y$ is then contained in $U$.

Conversely each summand is a retract of the wedge, by collapsing
the other summand to the glued point. Let $r:Z\to X$ be a retraction
onto a subspace of a well-filtered space. For a filtered family
$\mathcal K$ of compact saturated subsets of $X$, take the saturations
$\uparrow_Z K$ in $Z$. They are compact, since every open cover of
$K$ covers its saturation, and they still form a filtered family.
As $r$ is monotone for the specialisation orders and fixes $K$,
$\uparrow_Z K\subseteq r^{-1}(K)$. If $\bigcap\mathcal K\subseteq U$
with $U$ open in $X$, the intersection of the saturations lies in
$r^{-1}(U)$. Thus some $\uparrow_Z K$ lies in $r^{-1}(U)$, which
gives $K\subseteq U$. $\blacksquare$
