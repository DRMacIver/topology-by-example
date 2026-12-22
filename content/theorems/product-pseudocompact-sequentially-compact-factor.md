---
name: Products of pseudocompact and sequentially compact spaces
kind: transfer
operator: product
clauses:
  - [~arg1.pseudocompact, ~arg2.sequentially-compact, result.pseudocompact]
  - [~arg1.sequentially-compact, ~arg2.pseudocompact, result.pseudocompact]
status: lean
lean: TopologyByExample.ProductFactors.pseudocompactSpace_prod
lean_proof: "⟨fun h k ↦ by let := h; let := k; exact TopologyByExample.ProductFactors.pseudocompactSpace_prod, fun h k ↦ by let := h; let := k; exact TopologyByExample.ProductFactors.pseudocompactSpace_prod'⟩"
---
## Statement

If $X$ is [pseudocompact](../properties/pseudocompact.md) and $Y$ is
[sequentially compact](../properties/sequentially-compact.md), then $X\times Y$ and $Y\times X$ are
pseudocompact.

## Proof

It is enough to treat $X\times Y$ and to show that every continuous $f:X\times Y\to\mathbb R$ is bounded above,
since the same then holds for $-f$. Suppose that $f$ is not bounded above. For each $n$ choose
$(x_n,y_n)$ with $f(x_n,y_n)>n$. Passing to a subsequence, we may assume that $(y_n)$ converges to a point $y$
of $Y$. The set
$K=\{y\}\cup\{y_n:n\in\mathbb N\}$ is compact.

Let $g(x)=\max_{k\in K}f(x,k)$. Since $K$ is compact and nonempty, $g$ is a continuous real-valued function on
$X$. As $X$ is pseudocompact, $g$ is bounded above. But $g(x_n)\geq f(x_n,y_n)>n$ for every $n$, a
contradiction. $\blacksquare$
