---
name: Products of a sequential space and a countably compact space
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.countably-metacompact, ~arg2.countably-compact, result.countably-metacompact]
  - [~arg2.sequential, ~arg2.countably-metacompact, ~arg1.countably-compact, result.countably-metacompact]
  - [~arg1.sequential, ~arg1.countably-paracompact, ~arg2.countably-compact, result.countably-paracompact]
  - [~arg2.sequential, ~arg2.countably-paracompact, ~arg1.countably-compact, result.countably-paracompact]
  - [~arg1.sequential, ~arg1.countably-compact, ~arg2.countably-compact, result.countably-compact]
  - [~arg2.sequential, ~arg2.countably-compact, ~arg1.countably-compact, result.countably-compact]
status: lean
lean: TopologyByExample.ProductCovering.countablyMetacompactSpace_prod_of_countablyCompactSpace
lean_proof: "⟨fun h k t ↦ by let := h; let := k; let := t; exact TopologyByExample.ProductCovering.countablyMetacompactSpace_prod_of_countablyCompactSpace, fun h k t ↦ by let := h; let := k; let := t; exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.countablyMetacompactSpace_prod_of_countablyCompactSpace, fun h k t ↦ by let := h; let := k; let := t; exact TopologyByExample.ProductCovering.countablyParacompactSpace_prod_of_countablyCompactSpace, fun h k t ↦ by let := h; let := k; let := t; exact (TopologyByExample.Homeomorph.countablyParacompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.countablyParacompactSpace_prod_of_countablyCompactSpace, fun h k t ↦ by let := h; let := k; let := t; exact TopologyByExample.ProductCovering.countablyCompactSpace_prod_of_sequentialSpace, fun h k t ↦ by let := h; let := k; let := t; exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff (Homeomorph.prodComm Y X)).mp TopologyByExample.ProductCovering.countablyCompactSpace_prod_of_sequentialSpace⟩"
---
## Statement

Let $X$ be a [sequential](../properties/sequential.md) space and let $Y$ be a
[countably compact](../properties/countably-compact.md) space. If $X$ is
[countably metacompact](../properties/countably-metacompact.md),
[countably paracompact](../properties/countably-paracompact.md) or countably compact, then $X\times Y$ and
$Y\times X$ have the same property.

## Proof

It is enough to treat $X\times Y$. First, the projection $\pi:X\times Y\to X$ is a closed map. Let
$A\subseteq X\times Y$ be closed. Since $X$ is sequential, it suffices to show that $\pi(A)$ contains the limits of
its convergent sequences. Let $(x_n,y_n)\in A$ and $x_n\to x$. The sequence $(y_n)$ has a cluster point
$y\in Y$. If $G$ and $H$ are neighbourhoods of $x$ and $y$, then $x_n\in G$ for all large $n$ and $y_n\in H$ for
infinitely many $n$, so $G\times H$ meets $A$. Hence $(x,y)\in\overline A=A$ and $x\in\pi(A)$.

Let $\mathcal U$ be a countable open cover of $X\times Y$. For a finite $\mathcal F\subseteq\mathcal U$ let
$$T(\mathcal F)=\{x\in X:\{x\}\times Y\subseteq\textstyle\bigcup\mathcal F\}.$$
This is the complement of the projection of the closed set $(X\times Y)\setminus\bigcup\mathcal F$, so it is
open. Each $\{x\}\times Y$ is countably compact, so the sets $T(\mathcal F)$ cover $X$, and there are countably
many of them.

If $X$ is countably compact, then finitely many sets $T(\mathcal F_1),\dots,T(\mathcal F_k)$ cover $X$, and
$\mathcal F_1\cup\dots\cup\mathcal F_k$ is a finite subcover of $\mathcal U$.

In the other two cases, let $\mathcal W$ be an open refinement of $\{T(\mathcal F)\}$ covering $X$ that is
point-finite, respectively locally finite. For $W\in\mathcal W$ choose a finite
$\mathcal F_W\subseteq\mathcal U$ with $W\subseteq T(\mathcal F_W)$. The sets $(W\times Y)\cap U$ with
$W\in\mathcal W$ and $U\in\mathcal F_W$ are open, cover $X\times Y$ and refine $\mathcal U$. Let $x\in X$, and let
$G$ be $\{x\}$ or a neighbourhood of $x$ meeting finitely many members of $\mathcal W$, according to the case. Then
$G\times Y$ meets only finitely many of the sets $(W\times Y)\cap U$. So they form a point-finite, respectively
locally finite, family. $\blacksquare$
