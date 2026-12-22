---
name: Closed-point wedges and metacompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.metacompact, ~arg2.metacompact, result.metacompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.metacompact, arg1.metacompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.metacompact, arg2.metacompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.metacompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.metacompactSpace_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metacompactSpace_iff.mp h).2⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). Their
[closed-point wedge sum](../operators/wedge.md) $X\vee Y$ is
[metacompact](../properties/metacompact.md) if and only if both $X$ and $Y$ are metacompact.

## Proof

*If both summands are metacompact, so is the wedge.* Suppose that $X$ and $Y$ are metacompact, and let $\mathcal U$ be an open cover of $X\vee Y$.
Write $g$ for the glued point and choose $U_0\in\mathcal U$ containing it. The traces of the members of
$\mathcal U$ on $X$ form an open cover of $X$, which has a point-finite open refinement
$\mathcal V$. Let $\mathcal W$ be such a refinement in $Y$. Put
$$\mathcal R=\{U_0\}\cup\{V\setminus\{g\}:V\in\mathcal V\}\cup\{W\setminus\{g\}:W\in\mathcal W\}.$$
The point $g$ is closed, and an open subset of a summand missing $g$ is open in $X\vee Y$, so the
members of $\mathcal R$ are open. They cover $X\vee Y$, and each lies in a member of $\mathcal U$.
A point of $X\setminus\{g\}$ lies in no set $W\setminus\{g\}$ and in finitely many members of $\mathcal V$, and
symmetrically for $Y\setminus\{g\}$. The point $g$ lies only in $U_0$. So $\mathcal R$ is point-finite.

*If the wedge is metacompact, so are both summands.* Each summand is a closed subspace of $X\vee Y$, and metacompactness passes to closed subspaces. $\blacksquare$
