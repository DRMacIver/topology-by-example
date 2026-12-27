---
name: "Fréchet–Urysohn attachments over a T₁ space"
kind: transfer
operator: attached-lines
clauses:
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
status: lean
lean: TopologyByExample.AttachedLines.discrete_of_frechet
lean_proof: "fun h k ↦ by let := h; let := k; exact TopologyByExample.AttachedLines.discrete_of_frechet"
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md). If the space $L(X)$ with
[attached lines](../operators/attached-lines.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md), then $X$ is
[discrete](../properties/discrete.md).

## Proof

Suppose $x$ is nonisolated in $X$. Every neighbourhood of $(x,0)$
contains a different origin and hence a nonzero point of that line.
Thus $(x,0)$ lies in the closure of the nonzero points on the other
lines. A sequence of such points converging to $(x,0)$ would visit
each line only finitely often, since its projections converge to $x$
and $X$ is $T_1$. Its range has finite trace on each line and empty
trace on the zero section. The range is therefore closed, a contradiction. $\blacksquare$
