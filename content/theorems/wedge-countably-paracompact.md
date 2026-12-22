---
name: Closed-point wedges and countable paracompactness
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.countably-paracompact, ~arg2.countably-paracompact, result.countably-paracompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.countably-paracompact, arg2.countably-paracompact]
status: lean
lean: TopologyByExample.ClosedPointWedge.countablyParacompactSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.countablyParacompactSpace_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyParacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyParacompactSpace_iff.mp h).2⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). Their
[closed-point wedge sum](../operators/wedge.md) $X\vee Y$ is
[countably paracompact](../properties/countably-paracompact.md) if and only if both $X$ and $Y$ are countably paracompact.

## Proof

*If both summands are countably paracompact, so is the wedge.* Suppose that $X$ and $Y$ are countably paracompact, and let $\mathcal U$ be a countable open cover of $X\vee Y$.
Write $g$ for the glued point and choose $U_0\in\mathcal U$ containing it. The traces of the members of
$\mathcal U$ on $X$ form a countable open cover of $X$, which has a locally finite open refinement
$\mathcal V$. Let $\mathcal W$ be such a refinement in $Y$. Put
$$\mathcal R=\{U_0\}\cup\{V\setminus\{g\}:V\in\mathcal V\}\cup\{W\setminus\{g\}:W\in\mathcal W\}.$$
The point $g$ is closed, and an open subset of a summand missing $g$ is open in $X\vee Y$, so the
members of $\mathcal R$ are open. They cover $X\vee Y$, and each lies in a member of $\mathcal U$.

It remains to see that $\mathcal R$ is locally finite. A point $x\in X\setminus\{g\}$ has an open
neighbourhood $N$ in $X$ meeting finitely many members of $\mathcal V$. Then $N\setminus\{g\}$ is open in
$X\vee Y$, misses $Y$, and meets finitely many members of $\mathcal R$. The same holds in
$Y\setminus\{g\}$. Finally, take open neighbourhoods $N$ of $g$ in $X$ and $N'$ of $g$ in $Y$ meeting
finitely many members of $\mathcal V$ and of $\mathcal W$ respectively. Then $N\cup N'$ is an open
neighbourhood of $g$ in $X\vee Y$ meeting finitely many members of $\mathcal R$.

*If the wedge is countably paracompact, so are both summands.* Each summand is a closed subspace of $X\vee Y$, and countable paracompactness passes to closed subspaces. $\blacksquare$
