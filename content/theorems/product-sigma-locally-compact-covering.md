---
name: Covering properties of products with a σ-compact, locally compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.metacompact, ~arg2.sigma-locally-compact, ~arg2.t2, result.metacompact]
  - [~arg2.metacompact, ~arg1.sigma-locally-compact, ~arg1.t2, result.metacompact]
  - [~arg1.countably-metacompact, ~arg2.sigma-locally-compact, ~arg2.t2, result.countably-metacompact]
  - [~arg2.countably-metacompact, ~arg1.sigma-locally-compact, ~arg1.t2, result.countably-metacompact]
  - [~arg1.countably-paracompact, ~arg2.sigma-locally-compact, ~arg2.t2, result.countably-paracompact]
  - [~arg2.countably-paracompact, ~arg1.sigma-locally-compact, ~arg1.t2, result.countably-paracompact]
status: lean
lean: TopologyByExample.ProductCovering.metacompactSpace_prod
lean_proof: "⟨fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact TopologyByExample.ProductCovering.metacompactSpace_prod, fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact (TopologyByExample.Homeomorph.metacompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.metacompactSpace_prod, fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact TopologyByExample.ProductCovering.countablyMetacompactSpace_prod, fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.countablyMetacompactSpace_prod, fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact TopologyByExample.ProductCovering.countablyParacompactSpace_prod, fun h k t ↦ by let := h; let := k.1; let := k.2; let := t; exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.countablyParacompactSpace_prod⟩"
---
## Statement

Let $Y$ be a [Hausdorff](../properties/t2.md) space that is
[σ-locally compact](../properties/sigma-locally-compact.md). If $X$ is
[metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md)
or [countably paracompact](../properties/countably-paracompact.md), then $X\times Y$ and $Y\times X$ have the
same property.

## Proof

It is enough to treat $X\times Y$. Since $Y$ is σ-compact and locally compact, there are compact sets
$E_0\subseteq E_1\subseteq\dots$ with union $Y$ such that $E_n\subseteq\operatorname{int}E_{n+1}$ for all $n$. They are
closed because $Y$ is Hausdorff. Put $E_{-1}=\varnothing$, and for $n\geq0$ let
$$S_n=\operatorname{int}(E_{n+1})\setminus E_{n-1},\qquad K_n=E_{n+1}.$$
Each $S_n$ is open and contained in the compact set $K_n$. The sets $S_n$ cover $Y$: if $n$ is least with
$y\in E_n$, then $y\in S_n$. The family $(S_n)_n$ is locally finite, because
$\operatorname{int}E_m$ misses $S_n$ whenever $n>m$.

Let $\mathcal U$ be an open cover of $X\times Y$, countable in the second and third cases. For a finite
$\mathcal F\subseteq\mathcal U$ and $n\in\mathbb N$ let
$$T_n(\mathcal F)=\{x\in X:\{x\}\times K_n\subseteq\textstyle\bigcup\mathcal F\}.$$
By the tube lemma $T_n(\mathcal F)$ is open. For fixed $n$ these sets cover $X$, since each
$\{x\}\times K_n$ is compact, and there are countably many of them if $\mathcal U$ is countable. So for each $n$
they have an open refinement $\mathcal W_n$ covering $X$ that is point-finite in the first two cases and locally
finite in the third. For $W\in\mathcal W_n$ choose a finite $\mathcal F_{n,W}\subseteq\mathcal U$ with
$W\subseteq T_n(\mathcal F_{n,W})$. Let $\mathcal R$ consist of the sets
$$(W\times S_n)\cap U,\qquad n\in\mathbb N,\ W\in\mathcal W_n,\ U\in\mathcal F_{n,W}.$$
These sets are open, and each lies in a member of $\mathcal U$. They cover $X\times Y$: given $(x,y)$,
choose $n$ with $y\in S_n$ and $W\in\mathcal W_n$ with $x\in W$. Then
$(x,y)\in\{x\}\times K_n\subseteq\bigcup\mathcal F_{n,W}$.

A point $(x,y)$ has $y\in S_n$ for only finitely many $n$. If each $\mathcal W_n$ is point-finite, then for
each of these $n$ only finitely many $W\in\mathcal W_n$ contain $x$, and each $\mathcal F_{n,W}$ is finite. So
$\mathcal R$ is point-finite. If each $\mathcal W_n$ is locally finite, choose a neighbourhood $B$ of $y$ meeting
only finitely many sets $S_n$, and a neighbourhood $A$ of $x$ meeting, for each of these $n$, only finitely many
members of $\mathcal W_n$. Then $A\times B$ meets only finitely many members of $\mathcal R$, so $\mathcal R$ is
locally finite. $\blacksquare$
