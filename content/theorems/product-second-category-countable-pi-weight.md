---
name: Second category products with a countable π-base
kind: transfer
operator: product
clauses:
  - [~arg1.second-category, ~arg2.second-category, ~arg2.countable-pi-weight, result.second-category]
  - [~arg1.second-category, ~arg2.second-category, ~arg1.countable-pi-weight, result.second-category]
status: lean
lean: TopologyByExample.ProductFactors.meagre_or_meagre
lean_proof: "⟨fun h k t m ↦ by let := t; exact (TopologyByExample.ProductFactors.meagre_or_meagre m).elim h k, fun h k t m ↦ by let := t; exact (TopologyByExample.ProductFactors.meagre_or_meagre (by simpa [Prod.swap_surjective.range_eq] using (Homeomorph.prodComm X Y).isInducing.isMeagre_image m)).elim k h⟩"
---
## Statement

Let $X$ and $Y$ be spaces of [second category](../properties/second-category.md). If one of them has a
[countable π-base](../properties/countable-pi-weight.md), then $X\times Y$ is of second category.

## Proof

By symmetry, suppose that $Y$ has a countable π-base $\mathcal B$. We show that if $X\times Y$ is meagre and
$X$ is not, then $Y$ is meagre. Write $X\times Y=\bigcup_nN_n$, where each $N_n$ is closed and has empty
interior. For $n\in\mathbb N$ and $V\in\mathcal B$ let
$$A_{n,V}=\{x\in X:\{x\}\times V\subseteq N_n\}=\bigcap_{y\in V}\{x:(x,y)\in N_n\}.$$
This set is closed. If $G$ is its interior, then $G\times V$ is an open subset of $N_n$, so it is empty. As
$V\neq\varnothing$, it follows that $G=\varnothing$. So the sets $A_{n,V}$ are countably many nowhere dense
sets, and since $X$ is not meagre there is a point $x$ in none of them.

For each $n$ the set $M_n=\{y\in Y:(x,y)\in N_n\}$ is closed. If its interior were nonempty, it would contain
some $V\in\mathcal B$, and then $x\in A_{n,V}$. So $M_n$ is nowhere dense. Since $Y=\bigcup_nM_n$, the space $Y$
is meagre. $\blacksquare$
