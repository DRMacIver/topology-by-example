---
name: Bump functions at closed points of σ-discrete pseudonormal spaces
kind: general
concerns:
  properties: [sigma-discrete, pseudonormal, compact]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.PseudonormalSpace.bump_of_compact_closed_nhds_sigmaDiscrete
---
## Statement

Let $X$ be [σ-discrete](../properties/sigma-discrete.md) and
[pseudonormal](../properties/pseudonormal.md). Suppose $x$ is a closed
point with a compact closed neighbourhood $K$. For every open
neighbourhood $U$ of $x$ there is a continuous nonnegative real
function on $X$ taking the value $1$ at $x$ and vanishing outside $U$.

## Proof

Let $q:X\to X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
Each discrete subspace meets each fibre of $q$ in at most one point,
so every fibre is countable. Hence
[$X_0$ is pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).

Since $q$ is continuous, open and closed, $q(x)$ is a closed point
with compact closed neighbourhood $q(K)$, and $q(U)$ is an open
neighbourhood of $q(x)$. Apply the
[bump function result for $T_0$ spaces](closed-point-bumps-pseudonormal.md)
to obtain a continuous $g:X_0\to[0,\infty)$ equal to $1$ at $q(x)$
and zero outside $q(U)$. Then $g\circ q$ has the required properties
since $q^{-1}(q(U))=U$. $\blacksquare$
