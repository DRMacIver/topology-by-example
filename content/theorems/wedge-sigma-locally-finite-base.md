---
name: Closed-point wedges and σ-locally finite bases
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sigma-locally-finite-base, ~arg2.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sigma-locally-finite-base, arg2.sigma-locally-finite-base]
status: lean
lean: TopologyByExample.ClosedPointWedge.sigmaLocallyFiniteBase_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.sigmaLocallyFiniteBase_iff.mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaLocallyFiniteBase_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaLocallyFiniteBase_iff.mp h).2⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md). Their
[closed-point wedge sum](../operators/wedge.md) $X\vee Y$ has a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if both $X$ and $Y$ do.

## Proof

*Bases of the summands give a base of the wedge.* Let $\bigcup_n\mathcal B_n$ and $\bigcup_n\mathcal C_n$ be bases of $X$ and $Y$ with every
$\mathcal B_n$ and every $\mathcal C_n$ locally finite. Write $g$ for the glued point. Each
$\mathcal B_n$ has only finitely many members containing $g$, so $\bigcup_n\mathcal B_n$ has only
countably many, and the same holds in $Y$. Hence the family of all sets
$B\cup C$ with $g\in B\in\bigcup_m\mathcal B_m$ and $g\in C\in\bigcup_m\mathcal C_m$ is countable and nonempty.
List it as $(G_n)_{n\in\mathbb N}$, with repetitions if necessary. Each $G_n$ is open in
$X\vee Y$, and these sets form a neighbourhood base at $g$. Put
$$\mathcal D_n=\{G_n\}\cup\{B\setminus\{g\}:B\in\mathcal B_n\}\cup\{C\setminus\{g\}:C\in\mathcal C_n\}.$$
The members of $\mathcal D_n$ are open, and $\bigcup_n\mathcal D_n$ is a base of $X\vee Y$.

Each $\mathcal D_n$ is locally finite. A point $x\in X\setminus\{g\}$ has an open neighbourhood $N$ in
$X$ meeting finitely many members of $\mathcal B_n$, and $N\setminus\{g\}$ is an open subset of
$X\vee Y$ missing $Y$. Points of $Y\setminus\{g\}$ are treated in the same way. If open neighbourhoods $N$ of
$g$ in $X$ and $N'$ of $g$ in $Y$ meet finitely many members of $\mathcal B_n$ and $\mathcal C_n$
respectively, then $N\cup N'$ is a neighbourhood of $g$ meeting finitely many members of
$\mathcal D_n$.

*A base of the wedge gives bases of the summands.* A σ-locally finite base restricts to one on every subspace, and both summands are subspaces of
$X\vee Y$. $\blacksquare$
