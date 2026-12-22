---
name: Finite subsets of σ-relatively compact spaces
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.sigma-relatively-compact, result.sigma-relatively-compact]
status: lean
lean: TopologyByExample.FiniteUpper.sigmaRelative
lean_proof: "fun _ ↦ TopologyByExample.FiniteUpper.sigmaRelative"
---
## Statement

If $X$ is [σ-relatively compact](../properties/sigma-relatively-compact.md), so is the space $H(X)$
of its nonempty finite subsets with the [upper Vietoris topology](../operators/finite-upper.md).

## Proof

Call $A\subseteq Y$ relatively compact if every open cover of $Y$ has a finite subfamily covering
$A$. We may assume that $X\ne\varnothing$.

*Products.* If $A\subseteq Y$ and $B\subseteq Z$ are relatively compact, then $A\times B$ is
relatively compact in $Y\times Z$. Let $\mathcal W$ be an open cover of the product. Fix $y\in Y$.
For each $z\in Z$ choose open sets $P_z\ni y$ and $Q_z\ni z$ with $P_z\times Q_z$ contained in a
member of $\mathcal W$. Finitely many $Q_z$ cover $B$. If $P^y$ is the intersection of the
corresponding sets $P_z$, taken to be $Y$ when there are none, then $P^y\times B$ is covered by
finitely many members of $\mathcal W$. Finitely many of the sets $P^y$ cover $A$, which proves the
claim. By induction, finite powers $A^n$ are relatively compact in $X^n$ when $A$ is relatively
compact in $X$.

*Images.* If $f\colon Y\to Z$ is continuous and $A$ is relatively compact in $Y$, then $f(A)$ is
relatively compact in $Z$, by taking inverse images of covers.

*The finite subsets.* Let $X=\bigcup_kA_k$ with each $A_k$ relatively compact. Finite unions of
relatively compact sets are relatively compact, so we may assume that $A_k\subseteq A_{k+1}$. For
$n\ge1$ the map $X^n\to H(X)$ taking $(x_1,\ldots,x_n)$ to $\{x_1,\ldots,x_n\}$ is continuous, since
the inverse image of $\Box U$ is $U^n$. The images of the sets $A_k^n$ are countably many relatively
compact sets. They cover $H(X)$, because a finite subset of $X$ is contained in some $A_k$.
$\blacksquare$
