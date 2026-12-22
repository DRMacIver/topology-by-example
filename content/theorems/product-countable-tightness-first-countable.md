---
name: Products of countably tight and first countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.countable-tightness, ~arg2.first-countable, result.countable-tightness]
  - [~arg1.first-countable, ~arg2.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.ProductFactors.countablyTightSpace_prod
lean_proof: "⟨fun h k ↦ by let := h; let := k; exact TopologyByExample.ProductFactors.countablyTightSpace_prod, fun h k ↦ by let := h; let := k; exact TopologyByExample.ProductFactors.countablyTightSpace_prod'⟩"
---
## Statement

If $X$ is [countably tight](../properties/countable-tightness.md) and $Y$ is
[first countable](../properties/first-countable.md), then $X\times Y$ and $Y\times X$ are countably tight.

## Proof

It is enough to treat $X\times Y$. Let $A\subseteq X\times Y$ and $(x,y)\in\overline A$, and let
$V_0\supseteq V_1\supseteq\dots$ be a neighbourhood base at $y$. For each $n$ let $A_n$ be the projection of
$A\cap(X\times V_n)$ to $X$. If $G$ is a neighbourhood of $x$, then $G\times V_n$ meets $A$, so $G$ meets
$A_n$. Thus $x\in\overline{A_n}$, and there is a countable $C_n\subseteq A_n$ with $x\in\overline{C_n}$. Choose a
countable $D_n\subseteq A\cap(X\times V_n)$ whose projection is $C_n$, and let $D=\bigcup_nD_n$.

The set $D$ is a countable subset of $A$. Let $G$ be a neighbourhood of $x$ and $H$ a neighbourhood of $y$.
Choose $n$ with $V_n\subseteq H$. Some point of $C_n$ belongs to $G$, and it is the projection of a point of
$D_n$ in $G\times V_n\subseteq G\times H$. So $(x,y)\in\overline D$. $\blacksquare$
